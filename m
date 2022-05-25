From: "jakuzure" <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Package_=E2=80=98python3.9-pyopenssl-22.0.0=E2=80=99_is_marked_?= =?utf-8?q?as_broken,_refusing_to_evaluate?=
Date: Wed, 25 May 2022 09:58:21 +0000
Message-ID: <174457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174457
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
error: Package ‘python3.9-pyopenssl-22.0.0’ in /nix/store/x5k4pqinh3ijsmvaa4pzypaw7hvdjhl5-nixpkgs/nixpkgs/pkgs/development/python-modules/pyopenssl/default.nix:73 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
```

### Steps To Reproduce
Trying to install above package on an M1 mac

### Expected behavior
No error message, couldn't find an open issue on Github about this yet

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.4.0, macOS 12.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"darwin, home-manager, nixpkgs"`
 - channels(chrz): `"darwin, home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174457
