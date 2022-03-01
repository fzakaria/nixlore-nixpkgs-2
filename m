From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obsidian and electron_13
Date: Tue, 01 Mar 2022 18:34:28 +0000
Message-ID: <162402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162402
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Obsidian (`pkgs.obsidian`) depends on `pkgs.electron_13` that is marked as insecure so it doesn't build without allowing insecure packages or doing some override shenanigans. Why the electron used by obsidian wasn't changed or bumped to a newer one?

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p obsidian`
2. Package `electron-13.6.9 is marked as insecure refusing to evaluate
### Expected behavior
Download the required stuff and put in the PATH

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

### Notify maintainers
@ConradMearns  @zaninime

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
lucasew@acer-nix ~/.dotfiles 130$ nix-shell -p nix-info --run "nix-info -m"
warning: Git tree '/home/lucasew/.dotfiles' is dirty
warning: Git tree '/home/lucasew/.dotfiles' is dirty
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - nixpkgs: `/nix/store/74hq7jg8hl7lmzh03wfrc1fijh1wrygk-nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162402
