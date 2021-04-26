From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon screenshot glitch
Date: Mon, 26 Apr 2021 17:49:28 +0000
Message-ID: <120765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120765
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i didn't took a screenshot for some time, the first one is glitched. The second is as expected.

![Screenshot from 2021-04-22 03-05-06](https://user-images.githubusercontent.com/91113/116127106-bb89b900-a6c7-11eb-995c-be8acbc0f476.png)

Often it has parts of the framebuffer in it like this:

![Screenshot from 2021-04-21 23-50-50](https://user-images.githubusercontent.com/91113/116127287-f1c73880-a6c7-11eb-9059-f5ad0d55b697.png)

This happens only with the screenshot feature where you select an area (SHIFT+PRINT).

**To Reproduce**
Steps to reproduce the behavior:
1. use pantheon desktop
2. SHIFT+PRINT
3. see screenshot

**Expected behavior**
screenshots not glitched

**Additional context**
This didn't happen some time ago.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.13, NixOS, 21.05pre283367.0a5f5bab0e0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(root): `"home-manager-20.09, nixos-21.05pre283367.0a5f5bab0e0, nixos-hardware, nixos-unstable-21.05pre283367.0a5f5bab0e0"`
 - nixpkgs: `/home/davidak/.cache/nixpkgs-review/pr-95225/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120765
