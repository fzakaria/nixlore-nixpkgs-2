From: "tesujimath" <tesujimath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xscreensaver missing runtime dependency on appres
Date: Tue, 14 Mar 2023 21:45:36 +0000
Message-ID: <221225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221225
X-GitHub-Login: tesujimath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
XScreensaver popped up an error message saying "can't find appres"

### Steps To Reproduce
1. Run XScreensaver
2. Wait for a long time until the particular screensaver module which failed in this way is activated

Sorry I failed to notice which screensaver module was running at the time, it was very brief!

### Expected behavior
No error message

### Screenshots

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.2, NixOS, 22.11 (Raccoon), 22.11.1482.8c54d842d95`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(sjg): `""`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221225
