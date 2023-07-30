From: "zhengpd" <zhengpd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: iredis builder failed
Date: Sun, 30 Jul 2023 12:48:03 +0000
Message-ID: <246183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246183
X-GitHub-Login: zhengpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

1. add iredis in nix home-manager packages list

### Build log
```
error: builder for '/nix/store/lwgmpzbz12qxwmhhlm69zggii10fpjgb-iredis-1.13.0.drv' failed with exit code 1;
       last 10 log lines:
       > installing
       > Executing pipInstallPhase
       > /private/tmp/nix-build-iredis-1.13.0.drv-0/iredis-1.13.0/dist /private/tmp/nix-build-iredis-1.13.0.drv-0/iredis-1.13.0
       > Processing ./iredis-1.13.0-py3-none-any.whl
       > Requirement already satisfied: configobj<6.0,>=5.0 in /nix/store/h77y3db8693yskqjwsbbw6nbq16xp4dk-python3.10-configobj-5.0.8/lib/python3.10/site-packages (from iredis==1.13.0) (5.0.8)
       > Requirement already satisfied: wcwidth in /nix/store/7ixgmkb355r91ljk6wy4yaacxbzqczj8-python3.10-wcwidth-0.2.6/lib/python3.10/site-packages (from iredis==1.13.0) (0.2.6)
       > Requirement already satisfied: mistune<3.0,>=2.0 in /nix/store/a76khrqzm8fsh1n33kxmk487lf0qib5h-python3.10-mistune-2.0.5/lib/python3.10/site-packages (from iredis==1.13.0) (2.0.5)
       > ERROR: Could not find a version that satisfies the requirement packaging<22.0,>=21.3 (from iredis) (from versions: none)
       > ERROR: No matching distribution found for packaging<22.0,>=21.3
       > 
```
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/246183
