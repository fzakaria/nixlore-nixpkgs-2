From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tomcat: 9.0.46 -> 9.0.53, 10.0.6 -> 10.0.11
Date: Thu, 16 Sep 2021 14:12:43 +0000
Message-ID: <138139.c920939948@nixpkgs.nixlore.dev>
In-Reply-To: <138139@nixpkgs.nixlore.dev>
References: <138139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138139#issuecomment-920939948
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138139` at 2b6f96fc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tomcat10
- tomcat9

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/tomcat/default.nix:27:7:
```
   |
27 |       maintainers = [ ];
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/tomcat/default.nix:15:5:
```
   |
15 |     installPhase =
   |     ^
```
--------

Result of `nixpkgs-review pr 138139` at 2b6f96fc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tomcat10
- tomcat9

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/tomcat/default.nix:27:7:
```
   |
27 |       maintainers = [ ];
   |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/tomcat/default.nix:15:5:
```
   |
15 |     installPhase =
   |     ^
```
