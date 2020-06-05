From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [20.03] Nautilus unable to open GVFS paths
Date: Fri, 05 Jun 2020 13:42:10 +0000
Message-ID: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
In Nautilus I'm unable to browse special paths like mtp, smb, sftp etc. None of these protocols seems to be available.
According to the documentation, I just have to add
```
services.gvfs.enable = true;
```
But this doesn't seem to work. I'm using Sway as a window manager, started directly without a display manager.

**To Reproduce**
Steps to reproduce the behavior:
1. Install ``nautilus`` and enable ``gvfs``
2. Run ``nautilus``, click on ``Other locations`` and try to open for example ``ssh://192.168.178.2``
3. Unable to open, no protocols are available

**Expected behavior**
Nautilus should be able to open gvfs volumes.

**Additional context**
My complete NixOS system configuration https://git.project-insanity.org/onny/nixos-lappy

**Notify maintainers**
@worldofpeace @lethalman @jtojnar @hedning  

**Metadata**
```
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev
copying path '/nix/store/hzrq5ccamfkwdkl9gqqsh3ryprzvs044-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.15, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2059.05a32d8e771"`
 - channels(onny): `"nixos-20.03.1422.1e90c46c2d9"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89542
