From: "alexpetrean80" <alexpetrean80@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zsh wrong behaviour of some keys
Date: Thu, 15 Sep 2022 20:50:28 +0000
Message-ID: <191389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191389
X-GitHub-Login: alexpetrean80
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
Pressing keys like "HOME", "END" produce no character and pressing "DELETE", "PGUP", "PGDOWN" produce a "~" in the zsh terminal

### Steps To Reproduce
Steps to reproduce the behavior:
1. run zsh in gnome terminal or konsole in any way(nix-shell, system package or user package)
2. try running the aforementioned keys
3. validate that the keys work as expected in kate/gnome editor, as well as in bash/fish

### Expected behavior
The keys working as expected

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
Noticed this bug while trying to delete a string using the "DELETE" button. thought that the key didn't work, tried other keys to see which work and which not, check that they work in gnome editor. changed gnome for kde, tried it in konsole, same issue
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.3050.d86a4619b7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(padfoot): `"home-manager-22.05.tar.gz"`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191389
