From: "necessarily-equal" <necessarily-equal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME's Archive Manager (file-roller) can't handle zip files by default [missing p7zip dep]
Date: Sat, 22 May 2021 03:04:47 +0000
Message-ID: <123956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123956
X-GitHub-Login: necessarily-equal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When opening a zip file, file-roller can't show the content, and can't extract it

**To Reproduce**
Install GNOME

**Expected behavior**
File-roller can open the most common archive format without people having to go fishing in nixpkgs

**Additional context**
Possible solution: add p7zip in depends

**Notify maintainers**
@hedning
@jtojnar

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.109, NixOS, 20.09.3774.a6847cb5460 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"nixos-20.09.3774.a6847cb5460, nixpkgs-git"`
 - channels(afontain): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

The problem seems to exist on master too.


**Maintainer information:**
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ file-roller ]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123956
