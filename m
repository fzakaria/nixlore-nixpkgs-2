From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.identify: 1.5.13 -> 1.5.14
Date: Mon, 22 Feb 2021 16:45:20 +0000
Message-ID: <114010.c783509972@nixpkgs.nixlore.dev>
In-Reply-To: <114010@nixpkgs.nixlore.dev>
References: <114010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114010#issuecomment-783509972
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114010` at 8c24833f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- pre-commit <https://gist.github.com/722c565e0a2f179503ca89427640a71b> (python38Packages.pre-commit)
- python37Packages.identify <https://gist.github.com/124ed2beadb923db2aa84735a435fcec>
- python37Packages.pre-commit <https://gist.github.com/e290f4e883138084b213a79c56a3543a>
- python38Packages.identify <https://gist.github.com/25f0fd000a9e92765a123930ddf9aaa5>
- python39Packages.identify <https://gist.github.com/65a7da0faa93f56be0b4b4b10d1c9c6c>
- python39Packages.pre-commit <https://gist.github.com/9e836f915bd72dfe99b0a4cd870758ea>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/identify/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
