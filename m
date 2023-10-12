From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no linuxKernel.packages.linux_latest
Date: Thu, 12 Oct 2023 08:57:19 +0000
Message-ID: <260636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260636
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
while we have `linuxKernel.packages.linux_{latest_libre,xanmod_latest}` and the actual latest in `linux_6_5`
and `linuxPackages_latest`
we don't have `linuxKernel.packages.linux_latest`

### Steps To Reproduce
Steps to reproduce the behavior:
1. in `nix repl '<nixpkgs>'`,
2. `linuxKernel.packages.`, press \<tab> and see no `linuxKernel.packages.linux_latest`

### Expected behavior
`linuxKernel.packages.linux_latest` to exist
or if `linuxKernel.packages` is equivalent to `linuxPackages_*` is equivalent and unmaintained, `linuxKernel.packages` to be deprecated?

### Notify maintainers

no listed maintainers for `linuxKernel.packages.linux_6_5` so pinging the maintainers of `linux_latest`
@TredwellGit @Ma27 @NeQuissimus @alyssais @thoughtpolice

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
> nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.12, NixOS, 23.11 (Tapir), 23.11.git.d2b5f3e28e2a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"musnix, nixos, nixos-hardware"`
 - channels(evils): `"home-manager, nixos-unstable, nixpkgs"`
 - nixpkgs: `/home/evils/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260636
