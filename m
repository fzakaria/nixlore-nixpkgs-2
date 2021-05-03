From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: 5.0.0 -> 5.0.1
Date: Mon, 03 May 2021 09:41:37 +0000
Message-ID: <121579.c831146852@nixpkgs.nixlore.dev>
In-Reply-To: <121579@nixpkgs.nixlore.dev>
References: <121579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121579#issuecomment-831146852
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121579` at 7bc3bdde run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bluej

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/bluej/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 121579` at 7bc3bdde run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bluej
