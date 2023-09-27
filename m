From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Starship + undistract-me results in unusable shell
Date: Wed, 27 Sep 2023 21:02:15 +0000
Message-ID: <257720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257720
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

See screenshot below - basically, I can still open a shell and type in commands, but they don't actually run at all.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `programs.bash.undistractMe.enable = true;` and `programs.starship.enable = true;`
2. Run `sudo nixos-rebuild switch`
3. Start a new Console

### Expected behavior

These two features should be able to co-exist.

### Screenshots

As you can see, the prompt is no longer usable at all:

![image](https://github.com/NixOS/nixpkgs/assets/168301/aee56e35-7e80-45a2-91f8-55d162fe4515)

### Additional information

Worked around this by disabling undistract-me.

### Notify maintainers

@bbigras @danth @davidtwco @Br1ght0ne @Frostman @marsam @kira-bruneau 

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.3759.261abe8a44a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257720
