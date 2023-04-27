From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zotero: desktop file keeps changing name
Date: Thu, 27 Apr 2023 19:18:06 +0000
Message-ID: <228579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228579
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On each update, the desktop file in $out/share/applications changes name.
I have the launcher pinned in latte-dock, but after each update, I have to unpin it and repin it again, or edit the configuration file for latte-dock.
Is there a specific reason to keep the version in the name of the file?
I think the only advantage would be if someone keeps various versions of zotero installed side-by-side, but for me, it is more of a drawback.

### Expected behavior
Desktop file keeps the same name over updates.

### Notify maintainers

@i077 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/228579
