From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 05 Dec 2020 05:10:18 +0000
Message-ID: <104810.c739127750@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-739127750
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm getting this error from `kapidox` now:
>
> ```
> build flags: -j8 -l8 SHELL=/nix/store/avpb88nl8gx2ghfj6w704b5sfzldn8rn-bash-4.4-p23>
> Scanning dependencies of target build
> Traceback (most recent call last):
>   File "setup.py", line 4, in <module>
>     from setuptools import setup
> ImportError: No module named setuptools
> ```
@Thra11 or @ttuegel can you cherry-pick this commit https://github.com/hamburger1984/nixpkgs/commit/17afe22bd318fab12e75befbdde148562fd191db
