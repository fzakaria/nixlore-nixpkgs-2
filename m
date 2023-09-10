From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postman doesn't launch after login
Date: Sun, 10 Sep 2023 01:56:20 +0000
Message-ID: <254325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254325
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Postman doesn't launch after login.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install and launch Postman
2. Do a browser login
3. App crashes & doesn't open again.

### Expected behavior
The app doesn't crash and opens.

### Additional context
Error when running Postman from the CLI: `Could not get the lock, quitting`

### Notify maintainers
@johnrichardrinehart @evanjs @tricktron @Crafter

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.49, NixOS, 23.11 (Tapir), 23.11.20230830.e7f38be`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/jfji1id0l3xxy8mgph757dwyngsjaamr-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254325
