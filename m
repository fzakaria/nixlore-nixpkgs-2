From: "AsterLenas" <AsterLenas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python-3.10-qtile-0.22.1
Date: Fri, 01 Sep 2023 12:28:09 +0000
Message-ID: <252769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252769
X-GitHub-Login: AsterLenas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. run `nixos-rebuild boot --upgrade`

### Build log

[qtile build fail log](https://gist.github.com/Zemrod/2b4dd102246e6643b3a378f426916b4e)

### Additional context

the unstable branch is used

### Notify maintainers

@arjan-s
@kamilchm

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.11 (Tapir), 23.11pre517472.b85ed9dcbf18`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252769
