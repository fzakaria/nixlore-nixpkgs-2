From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing x-scheme-handler directive in Zotero desktop file (zotero:// URL schemes don't work)
Date: Thu, 31 Mar 2022 09:57:01 +0000
Message-ID: <166547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166547
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Links like `zotero://select/library/items/GICAH8PU` do not work, since the `zotero:` scheme handler is not registered in the desktop entry file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install Zotero
2. Add stuff  to biblography
3. Try to select item using a url

### Expected behavior
The correct item is selected

### Additional context

* Related flathub issue: https://github.com/flathub/org.zotero.Zotero/issues/64
* I'm using 21.11 stable, a backport would be appreciated.

### Notify maintainers

@i077

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.102-1-MANJARO, Manjaro Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.1`
 - channels(pbsds): `"nixpkgs-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/pbsds/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/166547
