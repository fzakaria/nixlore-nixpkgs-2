From: "wizardwatch" <wizardwatch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim's checkhealth returns an error for perl
Date: Sun, 01 Aug 2021 23:09:24 +0000
Message-ID: <132368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132368
X-GitHub-Login: wizardwatch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When you run checkhealth inside neovim it returns an error, "Neovim::Ext" cpan module is not installed, for the perl provider. While that particular perl module is not packaged given there is no previously reported issue I would assume this is a regression, many packaged vim extensions applications rely on perl support. 

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install neovim (I am using home-manager but it seems to be reproducible no matter the method of install.)
2. run :checkhealth

### Expected behavior
Test passes

### Screenshots
If applicable, add screenshots to help explain your problem.

### Notify maintainers
@manveru
@rvolosatovs 
@ma27

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11.20210727.8ecc61c (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(wyatt): `"nixos-21.05pre281538.9e377a6ce42"`
 - channels(root): `"nixos-21.05pre290427.673aea9f84c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132368
