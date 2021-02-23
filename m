From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Tue, 23 Feb 2021 20:22:11 +0000
Message-ID: <114162.c784485252@nixpkgs.nixlore.dev>
In-Reply-To: <114162@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#issuecomment-784485252
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114162` at 42e4ff68 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- aws-workspaces <https://gist.github.com/254cdcb2e5fc2f2357969d2221207866>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/remote/aws-workspaces/default.nix:43:3:
```
   |
43 |   installPhase = ''
   |   ^
```
- warning: no-uri-literals <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-uri-literals.md>

URI literals are deprecated.
Near pkgs/applications/networking/remote/aws-workspaces/default.nix:55:16:
```
   |
55 |     homepage = https://clients.amazonworkspaces.com/;
   |                ^
```
