From: "schlichtanders" <schlichtanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dolphin "Show Hidden Places" Option is greyed out
Date: Thu, 21 Jul 2022 15:40:38 +0000
Message-ID: <182350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182350
X-GitHub-Login: schlichtanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In Dolphin the "Show Hidden Places" config is disabled and cannot be activated.

### Steps To Reproduce
Steps to reproduce the behavior:
1. channel 22.05
2. install kde
3. open dolphin like in the screenshot

### Expected behavior
The option "Show Hidden Places" should be clickable and enabling it should show recent files and other hidden places.
(I am especially looking for the recent files features)

### Screenshots
![image](https://user-images.githubusercontent.com/4255480/180254867-ca0ab5e9-9848-45bc-9134-95d942226b8d.png)

### Notify maintainers
@ttuegel

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.18.12, NixOS, 22.05 (Quokka), 22.05.1818.26fe7618c7e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.8.1`
- channels(root): `"nixos-22.05, nixos-unstable"`
- channels(ssahm): `"nixos-21.05.1226.f77036342e2"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182350
