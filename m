From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-gui error: No modules named 'dbus'
Date: Mon, 30 May 2022 19:25:38 +0000
Message-ID: <175512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175512
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting `protonvpn-gui` I'm getting an error message `No modules named 'dbus'`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `protonvpn-gui`
2. Start desktop app

### Expected behavior
No error message.

### Screenshots
![image](https://user-images.githubusercontent.com/6047658/171050030-04d5f064-66cf-4b85-8c21-5477a1133257.png)

### Additional context
Running GNOME 42.

### Notify maintainers

@WolfangAukang

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7, NixOS, 22.11 (Raccoon), 22.11pre380684.83658b28fe6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.0pre20220512_d354fc3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175512
