From: "viq" <viq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: salt requires a patch to work with new pyzmq
Date: Sun, 26 Jun 2022 09:08:04 +0000
Message-ID: <179165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179165
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://bugs.archlinux.org/task/75114 nicely describes the issue and the fix

### Steps To Reproduce
Steps to reproduce the behavior:
1. install salt on `nixos-unstable`
2. try to run it
3. observe errors

### Expected behavior
salt working

### Notify maintainers
@Flakebi and may be of interest to @takeda ;)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.11 (Raccoon), 22.11pre387997.60801d44897`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(root): `"nixos, nixpkgs"`
 - channels(viq): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/179165
