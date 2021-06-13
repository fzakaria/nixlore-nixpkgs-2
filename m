From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx-engines.table-other does not work
Date: Sun, 13 Jun 2021 12:03:55 +0000
Message-ID: <126748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126748
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
fcitx-engines.table-other does not work properly
**To Reproduce**
Steps to reproduce the behavior:
Add
```
  i18n = {
    defaultLocale = "en_US.UTF-8";
    inputMethod = {
      enabled = "fcitx";
      fcitx.engines = with pkgs.fcitx-engines; [ table-other ];
    };
  };
```
into your nixos config and rebuild.

**Expected behavior**
A clear and concise description of what you expected to happen.
I expect X-SAMPA to be found in the list of available input methods

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.05.906.cedcf2565c6 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(pancake): `""`
 - channels(root): `"nixos-21.05.906.cedcf2565c6, nixos-20.09-20.09.4316.85ed11208f8, nixos-unstable-21.11pre294109.fbfb79400a0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information: @ericsagnes
```yaml
# a list of nixos modules affected by the problem
module: fcitx
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126748
