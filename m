From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: duckstation: doesn't create .desktop file
Date: Sun, 03 Oct 2021 21:32:38 +0000
Message-ID: <140424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140424
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[Duckstation](https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/misc/emulators/duckstation/default.nix) doesn't create a .desktop file, which means that a user that wants to see its icon in the launcher will have to add the .desktop file manually in `~/.local/share/applications`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add the package `duckstation` in `configuration.nix`;
2. Open a program launcher;
3. Duckstation is not there.

### Expected behavior
The launcher shows Duckstation's icon.
Templates can be found in [Duckstation's repo](https://github.com/stenzek/duckstation/tree/master/extras/linux-desktop-files).

### Notify maintainers
@guibou

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140424
