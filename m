From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: _1password-gui gray screen on start
Date: Mon, 11 Sep 2023 23:26:11 +0000
Message-ID: <254640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254640
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Hi there,

I just updated my flake/system, and now after finishing a reboot, 1Password just starts with a gray screen. When you click around, at times minor parts of the interface will show (see screenshots).


### Steps To Reproduce
Steps to reproduce the behavior:
1. launchy the app with gnome launcher
2. see gray screen, close
3. launch at terminal: `1password &> 1p.log`
4. see gray screen, close

### Expected behavior
I would have expected to see the interface for 1password desktop.

### Screenshots

- default
![image](https://github.com/NixOS/nixpkgs/assets/10782881/b3cafb14-4fdb-4263-bab8-c3857bfc3576)

- clicking around the interface will at times show some interface elements.
![image](https://github.com/NixOS/nixpkgs/assets/10782881/72866dd9-5c7f-4b4a-aa92-0bd0d0d794c2)
![image](https://github.com/NixOS/nixpkgs/assets/10782881/a26f80fc-42be-41d3-9736-f9f25cd1252f)

- pressing alt shows the menu
![image](https://github.com/NixOS/nixpkgs/assets/10782881/ceee3468-08d4-4435-97bf-082d2f104c68)



### Additional context

- I launched the app with `1password &> 1p.log` to capture a log. 
[1p.log](https://github.com/NixOS/nixpkgs/files/12580993/1p.log)

### Notify maintainers

@timstott / @savannidgerinel / @maxeaubrey / @SebTM 

### Metadata

```shell
λ 1password --version
8.10.9
```

```console
λ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.51, NixOS, 23.11 (Tapir), 23.11.20230908.db9208a`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Thank you for your time.

Cheers, 
Dustin

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254640
