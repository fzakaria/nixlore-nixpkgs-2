From: "ollema" <ollema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode-extensions: make `vscode/extension/update_installed_extensions.sh` installable or runnable
Date: Sun, 12 Mar 2023 17:42:10 +0000
Message-ID: <220870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220870
X-GitHub-Login: ollema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi!

First off, I am very new to nix so I apologise in advance if I mess up the terminology.

I read on the wiki regarding updating vscode extensions:
https://nixos.wiki/wiki/Visual_Studio_Code#Updating_extension_versions

that you can clone the `nixpkgs` repo and run a script to update your installed extensions:
> clone the `nixpkgs` repo from GitHub, and run: `nixpkgs/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh`

But to me - it seems a bit odd to have to clone the repo (again?) to run this script.

If you already have `nixpkgs` as an input to your flake (which could contain a NixOS/home-manager/nix-darwin config for example) - then would it be possible to make this script installable/runnable as well?

Maybe not with `nix run` - not sure if that is the correct approach? But maybe there is a solution where you could leverage your existing `nixpkgs` input to be able to update your extensions without having to clone the repo separately.

Tagging @jonringer since you are listed as the maintainer/code owner for this script

Please feel free to close this issue if this is not possible and/or if this is not a good approach. Just wanted to suggest this idea since I think it can improve the user experience a bit! 🙂

### Steps to reproduce
N/A


## Technical details
N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220870
