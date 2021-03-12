From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powerline: 2.8.1 -> 2.8.2
Date: Fri, 12 Mar 2021 14:29:20 +0000
Message-ID: <116047.c797524546@nixpkgs.nixlore.dev>
In-Reply-To: <116047@nixpkgs.nixlore.dev>
References: <116047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116047#issuecomment-797524546
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116047` at 509028ab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- powerline <https://gist.github.com/281a5e3f443d5a0bbc73288354f1e92d> (python38Packages.powerline)
- python39Packages.powerline <https://gist.github.com/d0dd80560773f8e40e60164e95c1fa87>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/powerline/default.nix:50:3:
```
   |
50 |   meta = {
   |   ^
```
