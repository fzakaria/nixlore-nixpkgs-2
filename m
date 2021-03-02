From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: Fix broken unfree version
Date: Tue, 02 Mar 2021 11:22:04 +0000
Message-ID: <114830.c788835459@nixpkgs.nixlore.dev>
In-Reply-To: <114830@nixpkgs.nixlore.dev>
References: <114830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114830#issuecomment-788835459
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114830` at 704a0ab8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- elasticsearch <https://gist.github.com/d6caaa2b3a7e38a22db3c0e17e4e21b9> (elasticsearch6)

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/search/elasticsearch/6.x.nix:26:15:
```
   |
26 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/6.x.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114830` at 704a0ab8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- elasticsearch <https://gist.github.com/1f3de7b325c61d31aea6054c60d0c400> (elasticsearch6)
- elasticsearch7 <https://gist.github.com/86535a304c85bf9d2d02be7ee7001168>

  4 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/search/elasticsearch/6.x.nix:26:15:
```
   |
26 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/servers/search/elasticsearch/7.x.nix:37:15:
```
   |
37 |   patches = [ ./es-home-6.x.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/6.x.nix:42:3:
```
   |
42 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/search/elasticsearch/7.x.nix:53:3:
```
   |
53 |   installPhase = ''
   |   ^
```
