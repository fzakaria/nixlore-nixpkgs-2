From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-hub: 1.1.0 -> 2.1.0
Date: Sun, 14 Feb 2021 22:25:51 +0000
Message-ID: <113157.c778852023@nixpkgs.nixlore.dev>
In-Reply-To: <113157@nixpkgs.nixlore.dev>
References: <113157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113157#issuecomment-778852023
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113157` at 910e396d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- git-hub <https://gist.github.com/6eec72111a2031ebf75188ac97ff860d>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/version-management/git-and-tools/git-hub/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
