From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot rebuild: failed to extract archive (truncated gzip input)
Date: Thu, 04 May 2023 14:41:39 +0000
Message-ID: <229913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229913
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Cannot rebuild: failed to extract archive (truncated gzip input)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch`
2. Maybe the internet connection dropped at some point, it is not very stable here.

### Expected behavior
Can rebuild. If the gzip input is truncated, how can I identify which, and redownload it?

### Logs
```
[:~] 34m46s 1 % nixos-rebuild switch
Finished at 20:01:29 after 3s
building Nix...
building the system configuration...
error: failed to extract archive (truncated gzip input)
⚠︎ Exited with 1 errors reported by nix at 20:01:40 after 9s
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05pre476638.e78d25df6f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(aroun): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229913
