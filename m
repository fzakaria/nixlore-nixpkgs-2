From: "jhp0tter" <jhp0tter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "NixOS Manual" icon is distorted on GNOME
Date: Mon, 12 Sep 2022 01:51:22 +0000
Message-ID: <190867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190867
X-GitHub-Login: jhp0tter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The icon for the NixOS Manual application (which opens the HTML manual in the user's browser) is distorted when displayed in the GNOME app grid.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have `documentation.nixos.enable = true` and `documentation.doc.enable = true` set
2. Run GNOME Shell
3. Look at the app grid

### Expected behavior
The NixOS icon should be properly scaled in the app grid, like the other icons.

### Screenshots
![image](https://user-images.githubusercontent.com/107580327/189559923-1f6a4516-2b68-4286-a26e-841dbdbfd437.png)

### Additional context
The desktop entry references `nix-snowflake.png` which is found in the `nixos-icons` package.

### Notify maintainers
@andir (`git blame` shows that this is the person who added the desktop entry)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.11 (Raccoon), 22.11pre405560.2da64a81275`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190867
