From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wire-desktop blocks UI with login screen
Date: Mon, 12 Dec 2022 02:54:02 +0000
Message-ID: <205707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205707
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
wire-desktop will show the login screen after a few seconds on startup, even after clearing `~/.config/Wire` and logging into a new session.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Wire
2. If not already logged into an account, log in
3. Wait a few seconds
4. The UI will redirect to the login screen with no way to return to the normal UI for your logged-in account

### Expected behavior
To be able to navigate the account UI without interruption.

### Screenshots
![image](https://user-images.githubusercontent.com/2313201/206950415-507ede49-20c4-41c1-b092-b856d26872ad.png)

### Notify maintainers
@arianvp @Kiwi @toonn 

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.12, NixOS, 22.11 (Raccoon), 22.11.20221210.9c5e57f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(aidan): `"nixpkgs"`
 - channels(root): `"nixos"`
 - nixpkgs: `/home/aidan/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205707
