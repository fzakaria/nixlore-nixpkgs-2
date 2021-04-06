From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.14.0 -> 1.15.1
Date: Tue, 06 Apr 2021 08:01:11 +0000
Message-ID: <118647.c813915943@nixpkgs.nixlore.dev>
In-Reply-To: <118647@nixpkgs.nixlore.dev>
References: <118647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118647#issuecomment-813915943
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118647` at 97a29e86 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- syncthing-gtk

  1 package failed to build:

- syncthing-cli <https://gist.github.com/a974fed26690c876aa12b55456d61bf4>

  4 packages built successfully:

- qsyncthingtray
- syncthing
- syncthing-discovery
- syncthing-relay

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:21:9:
```
   |
21 |         ./add-stcli-target.patch
   |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118647` at 97a29e86 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- syncthing-gtk

  1 package failed to build:

- syncthing-cli <https://gist.github.com/ef7f65499019a77419c7c4c8d39813fb>

  4 packages built successfully:

- qsyncthingtray
- syncthing
- syncthing-discovery
- syncthing-relay

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/syncthing/default.nix:21:9:
```
   |
21 |         ./add-stcli-target.patch
   |         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
