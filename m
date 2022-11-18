From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python310Packages.sip:_6.7.1_=E2=86=92_6.7.4?=
Date: Fri, 18 Nov 2022 15:21:46 +0000
Message-ID: <201400.c1320169163@nixpkgs.nixlore.dev>
In-Reply-To: <201400@nixpkgs.nixlore.dev>
References: <201400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201400#issuecomment-1320169163
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
>   5 packages failed to build:
>
>
- electrum-grs
>
- faustStk
>
- koboredux
>
- magnetophonDSP.ConstantDetuneChorus
>
- veusz
>
>

`electrum-grs` & `koboredux` weren't built due to unfree licenses.

`faustStk`, `magnetophonDSP.ConstantDetuneChorus` and `veusz` failed to build with the same errors as on current `master` (dba0c71b6d15e323d4b8235d9474322520938dc8).

So it looks to me, like this can be merged without causing too much trouble.
