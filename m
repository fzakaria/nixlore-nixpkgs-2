From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] catatonit: init at 0.1.5, fix podman --init
Date: Tue, 02 Mar 2021 09:38:58 +0000
Message-ID: <114821.c788769905@nixpkgs.nixlore.dev>
In-Reply-To: <114821@nixpkgs.nixlore.dev>
References: <114821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114821#issuecomment-788769905
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114821` at a05a99c2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- catatonit <https://gist.github.com/287ae8b6b37689e68d67bb49045d145e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/virtualization/catatonit/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114821` at a05a99c2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- catatonit <https://gist.github.com/b3c91aedd9a5f25aed15326c36624929>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/applications/virtualization/catatonit/default.nix:27:3:
```
   |
27 |   checkPhase = ''
   |   ^
```
