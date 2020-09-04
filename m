From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: using mesa iris I get the error "kernel to old"
Date: Fri, 04 Sep 2020 10:17:32 +0000
Message-ID: <97103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97103
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I configured my system according to:
https://nixos.wiki/wiki/Intel_Graphics
to use iris.
After a rebuild + reboot I try to start sway.
I get the error message, that my kernel is too old and I should use at least kernel 4.16. I am running 5.7/5.8-zen.

**To Reproduce**
Steps to reproduce the behavior:
1. Update system configuration according to https://nixos.wiki/wiki/Intel_Graphics
2. Rebuild
3. Reboot
4. Start sway

**Expected behavior**
Sway starts or other error messages.

**Additional context**
This all happened in a try to resolve https://github.com/swaywm/sway/issues/5642 and could be related to #65017

**Notify maintainers**
@colemickens 
@vcunat 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.16, NixOS, 20.09pre239318.c59ea8b8a0e (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97103
