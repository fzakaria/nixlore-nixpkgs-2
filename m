From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing Nuitka from master can't find fuse library "(libfuse.so.x from fuse2, *not* fuse3)"
Date: Fri, 04 Feb 2022 19:29:13 +0000
Message-ID: <158154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158154
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`FATAL: Error, the fuse library (libfuse.so.x from fuse2, *not* fuse3) must be installed for onefile creation to work on Linux.`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `Nuitka` from master `(commit: 50178beea3b05144d557cc69a285670a7ca972f8)`
2. `nuitka3 --onefile --linux-onefile-icon=[path] --follow-imports [file].py`

### Expected behavior
I thought I'd get a binary out of this.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.4, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(shadowrylander): `"master"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158154
