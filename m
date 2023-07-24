From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ricochet package doesn't launch
Date: Mon, 24 Jul 2023 20:35:46 +0000
Message-ID: <245239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245239
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

the ricochet package fails with the error "the tor process was not started successfully, this is most likely an instalation or system error execvp: no such file or directory"

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix run nixpkgs#ricochet`

### Expected behavior
ricochet to launch

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/20211219/d918ea92-4be5-4f4d-89bc-6b7c7d4c3e9b)

### Additional context
the package should probably be updated to use ricochet-refresh, but that's currently segfaulting for an unknown reason
https://github.com/blueprint-freespeech/ricochet-refresh/issues/175

### Notify maintainers

@codsl
@jgillich
@np

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[I] hive@uranus : ~ ඞ
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.11 (Tapir), 23.11pre506474.12303c652b8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(hive): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245239
