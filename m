From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wifite2 requires iw to function
Date: Tue, 21 Mar 2023 17:31:45 +0000
Message-ID: <222394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222394
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `wifit2` package needs `iw` to function, and recommends also having `pyrit` (which isn't packaged so far as I can tell) and `macchanger` (which is packaged)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p wifite2` or install it as normal
2. Attempt to use it
3. It fails, saying it needs `iw`

### Expected behavior
The application should ideally function.

### Screenshots
![Screenshot from 2023-03-21 13-28-33](https://user-images.githubusercontent.com/3945538/226692717-5a757f37-f0f2-4246-bdcd-40d4690fbfa6.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-zen2, NixOS, 22.11 (Raccoon), 22.11.20230319.eac7da7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(krutonium): `"nixos-22.11, nixos-22.11-22.11"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/xa3bhqwgzvil3s5zgiypv7bjy5jn69ri-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222394
