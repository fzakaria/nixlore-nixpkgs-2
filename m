From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tracker/tracker-miners: Whitelist "get_mempolicy"
Date: Sun, 16 Oct 2022 04:11:07 +0000
Message-ID: <196233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196233
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, some fails fail to be extracted by tracker. Reading somewhat related bug reports, it was advised to run tracker3 extract <file> to see what's going on. On every failed file, I get ```Disallowed syscall "get_mempolicy" caught in sandbox```
Searching, I found this bug report @ gnome gitlab https://gitlab.gnome.org/GNOME/tracker-miners/-/issues/234

### Expected behavior
Files are successfully scanned by tracker

### Notify maintainers
@bobby285271 @jtojnar @hedning @maxeaubrey
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
m911t at Taihou in ~ % nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.12-zen1, NixOS, 22.11 (Raccoon), 22.11pre417511.4428e233129`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196233
