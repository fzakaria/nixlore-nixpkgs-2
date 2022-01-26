From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timetagger: 22.1.2 -> 22.1.3
Date: Wed, 26 Jan 2022 00:10:45 +0000
Message-ID: <156774.c1021727540@nixpkgs.nixlore.dev>
In-Reply-To: <156774@nixpkgs.nixlore.dev>
References: <156774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156774#issuecomment-1021727540
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 156774` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python310Packages.timetagger

  2 packages built:

- python39Packages.timetagger
- timetagger

The 3.10 python version already fails without the update with this error:
```
Executing pytestCheckPhase
/nix/store/0crblc1hxbxy1ql8kp7va7p10zr1i1sm-python3-3.10.1/bin/python3.10: No module named pytest
```
