From: "SnO2WMaN" <SnO2WMaN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCode cannot open zsh integrated terminal
Date: Fri, 15 Jul 2022 15:54:29 +0000
Message-ID: <181610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181610
X-GitHub-Login: SnO2WMaN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I am using Nix Flake (and home-manager) to manage my laptop and other settings, but after updating the inputs in flake, zsh suddenly stopped running in VSCode's Integrated Terminal after some time has passed. The problem is that zsh does not start in the Integrated Terminal of VSCode.
The problem is that no matter what generation of home-manager I rolled back to, I could not solve this problem.

From the screenshot, I think some setting (about permission) in `pkgs.vscode` is probably wrong, please check it.

### Expected behavior
Integrated terminal starts with zsh should be able to open but currently cannot.

### Screenshots
![2022_07_15__23_03_34](https://user-images.githubusercontent.com/15155608/179259711-f0764ef5-6618-4857-b44c-e59f475d938f.png)

It is possible to start zsh after starting with bash.

![2022_07_16__00_51_19](https://user-images.githubusercontent.com/15155608/179260237-c580c342-222e-430e-a3a9-10aa57bb3a4c.png)

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.10, NixOS, 22.11 (Raccoon), 22.11.20220711.38860c9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(sno2wman): `"home-manager"`
 - nixpkgs: `/nix/store/dwp21rcg5jq1dx3a1pyfdpa1lwx57wdv-source`
```
Currently my `nixpkgs` for `pkgs` commit rev is `github:NixOS/nixpkgs/38860c9e91cb00f4d8cd19c7b4e36c45680c89b5` (`nixos-unstable`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181610
