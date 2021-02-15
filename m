From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Mon, 15 Feb 2021 07:22:34 +0000
Message-ID: <113177.c779008844@nixpkgs.nixlore.dev>
In-Reply-To: <113177@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#issuecomment-779008844
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113177` at 285367ec run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dirdiff <https://gist.github.com/184ed8be0aaf4b036ceb6981030c6c0b>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/dirdiff/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
