From: "n3oney" <n3oney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fluffychat: missing zenity dependency
Date: Thu, 04 May 2023 11:19:37 +0000
Message-ID: <229879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229879
X-GitHub-Login: n3oney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The file picker in FluffyChat seems to require zenity, and doesn't open when it's not available in PATH.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run FluffyChat without zenity in path
2. Try to send a file

### Expected behavior
The file picker will open

### Screenshots
![image](https://user-images.githubusercontent.com/30625554/236188934-3ab51399-c92c-4472-920d-56a63687de18.png)

### Additional context
When running it from a `nix shell nixpkgs#zenity`, all works fine.

### Notify maintainers

@mkg20001 
@gilice 

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05.20230502.1a411f2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(neoney): `"nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229879
