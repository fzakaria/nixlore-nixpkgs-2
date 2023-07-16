From: "Freed-Wu" <Freed-Wu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `~/.nixprofie` should be `~/.local/state/nix/profile` when `nix.settings.use-xdg-base-directories = true;`
Date: Sun, 16 Jul 2023 16:44:56 +0000
Message-ID: <243826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243826
X-GitHub-Login: Freed-Wu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/users-groups.nix#L683>
```nix
    environment.profiles = [
      "$HOME/.nix-profile"
      "/etc/profiles/per-user/$USER"
    ];
```
When `nix.settings.use-xdg-base-directories = true;`, it should be `$HOME/.local/state/nix/profile`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243826
