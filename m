From: "genofire" <genofire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building yubikey_manager-4.0.7-py3-none-any.whl
Date: Fri, 14 Jan 2022 00:17:38 +0000
Message-ID: <154964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154964
X-GitHub-Login: genofire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Not valid cryptography in python3 ...

### Steps To Reproduce
Steps to reproduce the behavior:
1. homemanager switch
2. see "Screenshot"

### Expected behavior
Install yubikey-manager ;)

### Screenshots
```
building '/nix/store/aba8lahylkx7q6vj3kvwbgcx4baqkxm4-python3.9-yubikey-manager-4.0.7.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/2x9dw5bin2lkl3z6w05xfls8sw1k1csb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/yubikit/yubiotp.py
patching sources
substituteStream(): WARNING: pattern '/usr/bin/pkill' doesn't match anything in file 'ykman/pcsc/__init__.py'
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
copying path '/nix/store/llha99jhlp4hpglm4665jrsx0d2j5v9h-python3.9-aiohttp-cors-0.7.0' from 'https://cache.nixos.org'...
copying path '/nix/store/p54s1gjp9jia04gd81r178zwlrrj5afl-xfce4-terminal-0.8.10' from 'https://cache.nixos.org'...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Processing /build/source
  Running command /nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/bin/python3.9 /nix/store/kq65p5y7l8zvhh7lh6bm7ihmga58pmy0-python3.9-pip-21.3.1/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmplrivv5x6
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: yubikey-manager
  Running command /nix/store/dn4fwp0yx6nsa85cr20cwvdmg64xwmcy-python3-3.9.9/bin/python3.9 /nix/store/kq65p5y7l8zvhh7lh6bm7ihmga58pmy0-python3.9-pip-21.3.1/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py build_wheel /build/tmp2aopv01r
copying path '/nix/store/kgm5am0swm7ihyps0af89zysqqgb4s7y-python3.9-black-21.12b0' from 'https://cache.nixos.org'...
  Building wheel for yubikey-manager (pyproject.toml) ... done
  Created wheel for yubikey-manager: filename=yubikey_manager-4.0.7-py3-none-any.whl size=154707 sha256=30ed01c4b05fa8678bfefe2116130dbf13d7f06a5551655050fa1ab73459d706
  Stored in directory: /build/pip-ephem-wheel-cache-dmimbv_o/wheels/4e/ad/e4/8b34a2d71a66bf6c38e937ebdd6e1b8340c5ad8008d77a009a
Successfully built yubikey-manager
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./yubikey_manager-4.0.7-py3-none-any.whl
Requirement already satisfied: pyscard<3.0,>=1.9 in /nix/store/1q2g13w5k9m48rgj0k8xrj8f22074hji-python3.9-pyscard-2.0.2/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (2.0.2)
Requirement already satisfied: pyOpenSSL>=0.15.1 in /nix/store/kxm0wp6x06bv3six4vfjh46lz1jnwasd-python3.9-pyopenssl-20.0.1/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (20.0.1)
Requirement already satisfied: click<9.0,>=6.0 in /nix/store/nckfzfxmw7ywdzzsp1h06w8k94ryc7m5-python3.9-click-8.0.3/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (8.0.3)
ERROR: Could not find a version that satisfies the requirement cryptography<4.0,>=2.1 (from yubikey-manager) (from versions: none)
ERROR: No matching distribution found for cryptography<4.0,>=2.1
error: builder for '/nix/store/aba8lahylkx7q6vj3kvwbgcx4baqkxm4-python3.9-yubikey-manager-4.0.7.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./yubikey_manager-4.0.7-py3-none-any.whl
       > Requirement already satisfied: pyscard<3.0,>=1.9 in /nix/store/1q2g13w5k9m48rgj0k8xrj8f22074hji-python3.9-pyscard-2.0.2/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (2.0.2)
       > Requirement already satisfied: pyOpenSSL>=0.15.1 in /nix/store/kxm0wp6x06bv3six4vfjh46lz1jnwasd-python3.9-pyopenssl-20.0.1/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (20.0.1)
       > Requirement already satisfied: click<9.0,>=6.0 in /nix/store/nckfzfxmw7ywdzzsp1h06w8k94ryc7m5-python3.9-click-8.0.3/lib/python3.9/site-packages (from yubikey-manager==4.0.7) (8.0.3)
       > ERROR: Could not find a version that satisfies the requirement cryptography<4.0,>=2.1 (from yubikey-manager) (from versions: none)
       > ERROR: No matching distribution found for cryptography<4.0,>=2.1
       For full logs, run 'nix log /nix/store/aba8lahylkx7q6vj3kvwbgcx4baqkxm4-python3.9-yubikey-manager-4.0.7.drv'.

```
### Additional context
Add any other context about the problem here.

### Notify maintainers

@benley @mic92

@primeos as cryptography maintainer

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev
copying path '/nix/store/jaa5l5g36aj1wwlmk9lqhslclmdqms3x-bash-interactive-5.1-p12-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.90, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"nixos-22.05pre345234.b2737d4980a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154964
