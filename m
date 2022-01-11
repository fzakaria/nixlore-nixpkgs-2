From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yubikey-manager fails to build
Date: Tue, 11 Jan 2022 23:01:02 +0000
Message-ID: <154673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154673
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add yubikey-manager to environment.systemPackages and rebuild

### Expected behavior
It builds

### Additional context
```
building '/nix/store/jad7ilsxs5393kh0msp91b96i58vblr9-python3.9-yubikey-manager-4.0.7.drv'...
error: builder for '/nix/store/jad7ilsxs5393kh0msp91b96i58vblr9-python3.9-yubikey-manager-4.0.7.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./yubikey_manager-4.0.7-py3-none-any.whl
       > Requirement already satisfied: pyscard<3.0,>=1.9 in /nix/store/4r3xjl2qjjp771vxf8zh5f8lcb5i07fx-python3.9-pyscard-2.0.2/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (2.0.2)
       > Requirement already satisfied: pyOpenSSL>=0.15.1 in /nix/store/kxm0wp6x06bv3six4vfjh46lz1jnwasd-python3.9-pyopenssl-20.0.1/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (20.0.1)
       > Requirement already satisfied: click<9.0,>=6.0 in /nix/store/nckfzfxmw7ywdzzsp1h06w8k94ryc7m5-python3.9-click-8.0.3/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (8.0.3)
       > ERROR: Could not find a version that satisfies the requirement cryptography<4.0,>=2.1 (from yubikey-manager) (from versions: none)
       > ERROR: No matching distribution found for cryptography<4.0,>=2.1
       For full logs, run 'nix log /nix/store/jad7ilsxs5393kh0msp91b96i58vblr9-python3.9-yubikey-manager-4.0.7.drv'.
```
### Notify maintainers
@Mic92 @Lassulus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/pwz0d92vl5hjrvhiri3qzazxjnf1r8wy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154673
