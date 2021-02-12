From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tools: init at 1.6
Date: Fri, 12 Feb 2021 23:38:12 +0000
Message-ID: <112948.c778514066@nixpkgs.nixlore.dev>
In-Reply-To: <112948@nixpkgs.nixlore.dev>
References: <112948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112948#issuecomment-778514066
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112948` at c54c434b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ssh-tools <https://gist.github.com/0f3b2dcb6d61600ddd41d2db65a902af>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/ssh-tools/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
