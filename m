From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris package not updated to 0.5.13
Date: Thu, 08 Jun 2023 15:01:00 +0000
Message-ID: <236678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236678
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Lutris was updated to 0.5.13 here https://github.com/NixOS/nixpkgs/pull/216045. The problem is that Lutris version is still 0.5.12 and with that pr was not updated to version 0.5.13.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Lutris.
2. Open Lutris and click on the hamburger button and click on About Lutris.
3. The version that is shown is 0.5.12

### Expected behavior
The version to be 0.5.13 and not 0.5.12.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/116447301/54f76410-7969-4915-b061-c6d26bf698b4)

### Notify maintainers
@Madouura
@Kranzes

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.11 (Tapir), 23.11pre492103.4729ffac6fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236678
