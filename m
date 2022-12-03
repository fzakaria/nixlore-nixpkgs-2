From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-11-28
Date: Sat, 03 Dec 2022 14:50:33 +0000
Message-ID: <203426.c1336175209@nixpkgs.nixlore.dev>
In-Reply-To: <203426@nixpkgs.nixlore.dev>
References: <203426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203426#issuecomment-1336175209
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have a few build regressions printing
```
error: invalid conversion from 'mpfr_srcptr'
```
but the straightforward solution rebuilds stdenv, so I suppose they will get left for the next iteration.  (commit cfe4a8d8702)
