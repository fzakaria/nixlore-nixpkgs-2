From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxychains: 4.2.0 -> 4.4.0
Date: Sat, 13 Feb 2021 12:23:08 +0000
Message-ID: <112994.c778611384@nixpkgs.nixlore.dev>
In-Reply-To: <112994@nixpkgs.nixlore.dev>
References: <112994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112994#issuecomment-778611384
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112994` at 12b4eaab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- proxychains <https://gist.github.com/195596f49867a3b528e651395d3d5cf2>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/networking/proxychains/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
