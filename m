From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris: can't login to GOG/Humble Bundle (blank/freezed window)
Date: Sat, 19 Mar 2022 12:37:27 +0000
Message-ID: <164856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164856
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When opening the GOG login page, the window just stays blank.
With the Humble Bundle page, the window begins to load but then just freezes.

It is worth noting that even though the window is blank/freezed, you can still interact with the page itself (try to mouseover inputs and you can see that your cursor's shape is changing)

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open Lutris
2. Click on the "Connect" button next to GOG
3. It just stays blank. Wait for a bit to confirm and close it
4. Click on the "Connect" button next to Humble Bundle
5. Begins to load but then it freezes.

### Expected behavior
Login pages should be viewable.

### Screenshots
![image](https://user-images.githubusercontent.com/72203260/159121123-98e3668d-8579-4b50-a18e-b8975b9de66c.png)
![image](https://user-images.githubusercontent.com/72203260/159121327-8b5cce04-eb1a-46b7-a9e7-370055c4ccd0.png)

### Additional context
FWIW, everything working perfectly on Arch.

### Notify maintainers

@Chiiruno

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.27-xanmod1-tt, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0`
 - channels(root): `"nixos-22.05pre347261.6d8215281b2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/164856
