From: "td5038" <td5038@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS flake config won't build because of missing attribute
Date: Thu, 20 Jul 2023 19:54:16 +0000
Message-ID: <244556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244556
X-GitHub-Login: td5038
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixos-rebuild` won't build my dotfiles I ripped from @fufexan because boot.kernelPackages.extend does not exists.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a flakes-based config
2. Don't use a default kernel
3. Watch it blow up

### Expected behavior
I expected it to build correctly.

### Screenshots
![Screenshot_20230720_122919](https://github.com/NixOS/nixpkgs/assets/93895804/d64b2d57-c7c4-4ced-9450-2971118ee246)

### Additional context
It doesn't change whether I used an out-of-nixpkgs or in-nixpkgs kernel.

### Notify maintainers
@TredwellGit
@Ma27
@NeQuissimus

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.05 (Stoat), 23.05.2084.08700de174b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/244556
