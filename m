From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opam: 2.0.8 -> 2.1.0
Date: Mon, 26 Jul 2021 16:14:30 +0000
Message-ID: <131572.c886839819@nixpkgs.nixlore.dev>
In-Reply-To: <131572@nixpkgs.nixlore.dev>
References: <131572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131572#issuecomment-886839819
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-131572]$ nix log /nix/store/7vsd8z0f3jzgv1kqj86fy5hn0qj1rshl-ocaml4.12.0-opam-repository-2.1.0.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/47az795pg0k6mm127pxkj0n5lpdmjrrz-2.1.0.zip
source root is opam-2.1.0
setting SOURCE_DATE_EPOCH to timestamp 1626964667 of file opam-2.1.0/tests/reftests/var-option.test
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
applying patch /nix/store/59w8zqg7cqglx1y5ls35bkc2r2ivca82-download-tool.patch
patching file src/repository/opamRepositoryConfig.ml
Hunk #1 FAILED at 27.
1 out of 1 hunk FAILED -- saving rejects to file src/repository/opamRepositoryConfig.ml.rej
```
