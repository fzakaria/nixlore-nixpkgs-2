From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python311Packages.httpx fails to build
Date: Sat, 29 Oct 2022 21:13:30 +0000
Message-ID: <198533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198533
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
`nix build --no-link github:nixos/nixpkgs/3fc1cf0d0f29211ddc0c3c46437c753cb68d16c5#python311Packages.httpx`
### Build log
https://gist.github.com/ehllie/62bdb677dfdc57edd5dab05f1a1a15d8

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
```console
~
[I] ➜ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/gjnkgybhp1g6zzcmhv1mmvpp5g4m15c7-nix-info
copying path '/nix/store/gjnkgybhp1g6zzcmhv1mmvpp5g4m15c7-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.11 (Raccoon), 22.11.20221023.0e6df35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198533
