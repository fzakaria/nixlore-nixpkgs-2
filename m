From: "usdogu" <usdogu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bun crashes immediately
Date: Thu, 09 Feb 2023 14:47:03 +0000
Message-ID: <215517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215517
X-GitHub-Login: usdogu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bun crashes immediately when launching

nixpkgs: master @ fab09085df1b60d6a0870c8a89ce26d5a4a708c2
### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#bun`

### Expected behavior
Bun launching without error

## Additional context
```
fish: Job 1, 'nix run nixpkgs#bun' terminated by signal SIGILL (Illegal instruction)
```

### Notify maintainers
@DAlperin 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[dogu@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 23.05 (Stoat), 23.05.20230207.fab0908`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ismzj4bksv54y4x2b9spfvk9mqhbcwf8-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/215517
