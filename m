From: "snicket2100" <snicket2100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `image_optim` fails due to missing `oxipng`
Date: Mon, 06 Mar 2023 08:13:23 +0000
Message-ID: <219804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219804
X-GitHub-Login: snicket2100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`image_optim` fails with the following error:

```
Bin resolving errors:`
oxipng worker: `oxipng` not found; please provide proper binary or disable this worker (--no-oxipng argument or `:oxipng => false` through options)
```

It is needed to use the `--no-oxipng` flag to work around it.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `image_optim`.

### Expected behavior

`image_optim` working without the need to use the `--no-oxipng` flag every time.

### Notify maintainers

@srghma @nicknovitski 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 22.11 (Raccoon), 22.11.2912.d70f5cd5c3b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219804
