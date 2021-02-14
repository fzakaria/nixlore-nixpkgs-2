From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-hub: 1.1.0 -> 2.1.0
Date: Sun, 14 Feb 2021 22:25:26 +0000
Message-ID: <113157.c778851958@nixpkgs.nixlore.dev>
In-Reply-To: <113157@nixpkgs.nixlore.dev>
References: <113157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113157#issuecomment-778851958
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113157` at 910e396d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- git-hub <https://gist.github.com/af0a4e143e6e75eb8c690623692920f0>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-and-tools/git-hub/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
