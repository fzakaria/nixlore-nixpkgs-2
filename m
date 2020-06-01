From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda builder ignores deprecated modules
Date: Mon, 01 Jun 2020 07:39:50 +0000
Message-ID: <89287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89287
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Agda builder doesn't build deprecated modules

**To Reproduce**
1. Build Standard library
2. Realise Data.List.Any.agdai is not there

**Expected behavior**
I'm not sure if these should be included by i expect it is a good idea. This issue may be specific to standard library. We build the `Everything.agda` which does not include deprecated modules. However I have had a quick look and cannot see an alternative to this.

**Notify maintainers**
@turion 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.09pre227577.135073a87b7 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.09pre227577.135073a87b7, all-hies, emacs, home-manager, nixpkgs-wayland"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89287
