From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wsl: init at 4.5.0
Date: Mon, 19 Jan 2026 05:53:03 +0000
Message-ID: <260388.c3766523427@nixpkgs.nixlore.dev>
In-Reply-To: <260388@nixpkgs.nixlore.dev>
References: <260388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260388#issuecomment-3766523427
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 260388`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- wsl
```
error: Cannot build '/nix/store/i5h629vg9hdvl2i6qc611wj65slcvcpl-wsl-4.5.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6vk13zrrn14zih6jaa1irhp68ky6v41d-wsl-4.5.0
       Last 11 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/sf63jq3bbx4cw4xvvsynmhp9civk01nz-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > Building subPackage ./cmd/wsl
       > # golang.org/x/tools/internal/tokeninternal
       > vendor/golang.org/x/tools/internal/tokeninternal/tokeninternal.go:78:9: invalid array length -delta * delta (constant -256 of type int64)
       For full logs, run:
         nix log /nix/store/i5h629vg9hdvl2i6qc611wj65slcvcpl-wsl-4.5.0.drv
error: Cannot build '/nix/store/w4qa4nc2i6phi0x73w2nipgi1ccclyra-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4006j9790b2gspbmvj9pzfnv0h17qxwg-review-shell

```
