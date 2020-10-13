From: "ashkan-leo" <ashkan-leo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tmux is broken on Mac OS
Date: Tue, 13 Oct 2020 01:24:09 +0000
Message-ID: <100371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100371
X-GitHub-Login: ashkan-leo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
tmux crashes with the following error when I invoke it:
```
error creating /run/user/$(id -u)/tmux-501 (No such file or directory)
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install tmux. `nix-env -iA nixpkgs.tmux`
2. run tmux on mac os. `tmux`

**Expected behavior**
tmux should work with no problem

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

@rissson
@gnidorah
@oxij

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixpkgs-20.09pre236005.2b7c0dcdaab"`
 - channels(ashkanaleali): `"darwin, home-manager-20.03, nixpkgs-21.03pre245942.89281dd1dfe, nixpkgs-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100371
