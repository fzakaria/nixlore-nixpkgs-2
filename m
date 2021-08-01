From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tt-rss-plugin-auth-ldap: fix compat with latest tt-rss
Date: Sun, 01 Aug 2021 18:19:17 +0000
Message-ID: <132329.c890565120@nixpkgs.nixlore.dev>
In-Reply-To: <132329@nixpkgs.nixlore.dev>
References: <132329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132329#issuecomment-890565120
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132329` at 88a326a9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tt-rss-plugin-auth-ldap

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/tt-rss/plugin-auth-ldap/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/tt-rss/plugin-auth-ldap/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132329` at 88a326a9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tt-rss-plugin-auth-ldap

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/servers/tt-rss/plugin-auth-ldap/default.nix:15:5:
```
   |
15 |     (fetchpatch {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/tt-rss/plugin-auth-ldap/default.nix:26:3:
```
   |
26 |   installPhase = ''
   |   ^
```
