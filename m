From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cardinal: Cannot save or export patch
Date: Sun, 08 Jan 2023 21:19:40 +0000
Message-ID: <209754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209754
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Using Cardinal 22.11 from nixpkgs unstable, none of the export/save functionality seems to work (nothing happens, not even an error log).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch Cardinal
2. File > Save as / Export...
3. Nothing happens

### Expected behavior

A file prompt to save/export the patch

### Screenshots

![image](https://user-images.githubusercontent.com/21345269/211219488-4df2e7b1-7cd2-41eb-9d73-743910938559.png)

### Additional context

Same happens with `Export uncompressed json...`

### Notify maintainers
@magnetophon 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.81-xanmod1, NixOS, 23.05 (Stoat), 23.05pre439146.0fc9fca9c8d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(root): `"home-manager, nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209754
