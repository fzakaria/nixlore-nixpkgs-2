From: "Rudi9719" <Rudi9719@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SSSD Login Failed
Date: Wed, 05 Aug 2020 17:18:58 +0000
Message-ID: <94744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94744
X-GitHub-Login: Rudi9719
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Unable to authenticate SDDM via SSSD

**To Reproduce**
Steps to reproduce the behavior:
1. services.sssd.enable = true;
2. Provide services.sssd.config
3. Enable security.pam.services.sddm.makeHomeDir = true;
4. Enable the X11 windowing system.
  services.xserver.enable = true;
  services.xserver.layout = "us";
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;


**Expected behavior**
Users should now be able to log in via SSSD using SDDM

**Screenshots**
N/A

**Additional context**
Regular login via console, or ssh seems to be working

**Notify maintainers**
@flokli 
@aanderse 
@dasJ 
@e-user 
@arianvp 

**Metadata**
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev
copying path '/nix/store/d43v6bx7r6fcaq3fbbfd5mwh1f5s7rmg-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.53, NixOS, 20.03.2668.7c85b915892 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: 
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94744
