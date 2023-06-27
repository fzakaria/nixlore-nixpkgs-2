From: "rkunschke" <rkunschke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yuzu early access - global menu on kde wayland not working
Date: Tue, 27 Jun 2023 18:56:27 +0000
Message-ID: <240177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240177
X-GitHub-Login: rkunschke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using yuzu in the plasma wayland session with global menu enabled, the global menu is not working. It works on X11 without problems.

### Steps To Reproduce
Steps to reproduce the behavior:
1. add the global menu widget in a plasma wayland session
2. launch yuzu

### Notify maintainers

@K900 @sbruder @JoshuaFern @IvarWithoutBones @kira64xyz  
### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5-xanmod1, NixOS, 23.11 (Tapir), 23.11.20230625.1c9db97`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(reini): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I don't think the problem is upstream, because everything is working in the appimage version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240177
