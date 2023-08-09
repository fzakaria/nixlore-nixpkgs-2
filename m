From: "hgouni" <hgouni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: yubikey-manager
Date: Wed, 09 Aug 2023 16:24:59 +0000
Message-ID: <248159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248159
X-GitHub-Login: hgouni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `yubikey-manager`

### Build log
```
error: builder for '/nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv' failed with exit code 1;
       last 10 log lines:
       > Finished creating a wheel...
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./yubikey_manager-5.1.1-py3-none-any.whl
       > Requirement already satisfied: click<9.0,>=8.0 in /nix/store/scpriyvc9pn5zkccgds8ad53kv6d91l8-python3.10-click-8.1.6/lib/python3.10/site-packages (from yubikey-manager==5.1.1) (8.1.6)
       > ERROR: Could not find a version that satisfies the requirement keyring<24.0,>=23.4 (from yubikey-manager) (from versions: none)
       > ERROR: No matching distribution found for keyring<24.0,>=23.4
       > 
       For full logs, run 'nix log /nix/store/1gp0759l8412j54b15gw1f29y6zxwxpz-python3.10-yubikey-manager-5.1.1.drv'.
```
### Additional context

Done on NixOS unstable.

### Notify maintainers

@benley @Lassulus @pinpox

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.43, NixOS, 23.11 (Tapir), 23.11.20230807.5a8e924`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248159
