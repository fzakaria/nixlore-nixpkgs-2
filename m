From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_python: fix darwin build
Date: Tue, 11 May 2021 12:38:34 +0000
Message-ID: <122572.c838401887@nixpkgs.nixlore.dev>
In-Reply-To: <122572@nixpkgs.nixlore.dev>
References: <122572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122572#issuecomment-838401887
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122572` at a1845843 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- mod_python (apacheHttpdPackages.mod_python)

  3 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/servers/http/apache-modules/mod_python/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/http/apache-modules/mod_python/default.nix:11:15:
```
   |
11 |   patches = [ ./install.patch ];
   |               ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/apache-modules/mod_python/default.nix:29:3:
```
   |
29 |   meta = {
   |   ^
```
