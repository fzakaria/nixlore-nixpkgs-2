From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: latte-dock broken after update
Date: Mon, 26 Oct 2020 12:55:21 +0000
Message-ID: <101756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101756
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After updating between two unstable versions, latte-dock no longer shows open applications. Widgets and pinned applications still display, but will always open a new instance.

**To Reproduce**
Steps to reproduce the behavior:
1. Install `latte-dock`
2. Start `latte-dock`

**Expected behavior**
I expect latte-dock to show my open applications.

**Screenshots**
![image](https://user-images.githubusercontent.com/8355305/97174643-bd9aab80-1768-11eb-8cf7-b8cfa6a5fd97.png)


**Additional context**
None.

**Notify maintainers**
@benley @ysndr

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.1, NixOS, 21.03pre248236.bd017760509 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre248236.bd017760509, unstable-20.09pre239228.bd0e645f024"`
 - channels(leo60228): `"unstable-21.03pre248170.007126eef72"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: latte-dock
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/101756
