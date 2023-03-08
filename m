From: "aktaboot" <aktaboot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install script 'mount: command not found'
Date: Wed, 08 Mar 2023 20:30:38 +0000
Message-ID: <220211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220211
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
nixos-install script calls `mount` and `umount` but does not depend on them

On some systems, nixos-install will fail to find the mount and umount binaries on the system and therefore the install will get in a undesirable state. And the root password will not be prompted to the user.

@K900 suggested to use https://github.com/abathur/resholve 
@abathur 



### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.110-rockchip-rk3588, Debian GNU/Linux, 11 (bullseye), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220211
