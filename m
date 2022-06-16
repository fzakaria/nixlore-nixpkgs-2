From: "alpha-bit" <alpha-bit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: startx display manager does not support autoLogin.
Date: Thu, 16 Jun 2022 20:37:12 +0000
Message-ID: <177924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177924
X-GitHub-Login: alpha-bit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In options at "services.xserver.displayManager", when i "startx.enable=true;" and "autologin.enable=true;" ... nothing happens... :(

Previously tried to (wrongly) post this to nixos-search,
so there is already some comments over this here:

  https://github.com/NixOS/nixos-search/issues/492

### Steps To Reproduce
Steps to reproduce the behavior:
1. as explained above

### Expected behavior

I expected the startx would be started, and restarted when ever exited the window manager.

Also would be nice to have a ...displayManager.startx.xinitrc option.

### Screenshots
no applicable.

### Additional context
no context.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/177924
