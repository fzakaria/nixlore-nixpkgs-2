From: "ksalman" <ksalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.pyarrow
Date: Mon, 03 Apr 2023 23:37:29 +0000
Message-ID: <224550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224550
X-GitHub-Login: ksalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. nix-shell -p python310Packages.pyarrow

### Build log
https://gist.github.com/ksalman/aeebeab1c8c5980f1f97e520da6570fd

### Additional context

Add any other context about the problem here.

### Notify maintainers

@alyssais 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
ubuntu% nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info
copying path '/nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-156-generic, Ubuntu, 18.04.6 LTS (Bionic Beaver), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(ksalman): `"home-manager, nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/home/ksalman/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/224550
