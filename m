From: "Industrial" <Industrial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [tor-browser] Opening Tor Browser twice results in an error and unusable window
Date: Sat, 15 Jul 2023 08:04:17 +0000
Message-ID: <243605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243605
X-GitHub-Login: Industrial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Tor Browser crashes when you execute the command twice

### Steps To Reproduce
Steps to reproduce the behavior:
1.

    services.tor.client.enable = true;
    services.tor.enable = true;
    services.tor.openFirewall = true;
  
    environment.systemPackages = with pkgs; [
      tor-browser-bundle-bin
    ];
2. `tor-browser`
3. `tor-browser`
4. Tor Browser is already running, but is not responding. To use Tor Browser, you must first close the existing Tor Browser process, restart your device, or use a different profile.

### Expected behavior
Two windows (or a new tab if you add `--new-tab` for example).

### Notify maintainers
@felschr @panicgh 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.38, NixOS, 23.11 (Tapir), 23.11.20230712.2de8efe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"home-manager, nixos-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/243605
