From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Neovim opt packages are put in start directory
Date: Sat, 17 Sep 2022 05:55:10 +0000
Message-ID: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
All of my Neovim plugins that I installed as opt are put in the start directory, forcing them to autoload.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Neovim plugins via the module. (`programs.neovim.configure.packages.myVimPackage.opt = [ # Put plugins here ];`)
2. Build the system
3. Run `ls` on the opt folder (`/nix/store/hash-vim-pack-dir/pack/myNeovimPackages/opt`)

### Expected behavior
A clear and concise description of what you expected to happen.
Nix should install Neovim packages from the opt list into the opt folder.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@manveru @rvolosatovs

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.8, NixOS, 22.11 (Raccoon), 22.11.20220914.1158501`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191614
