From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: freac: fix codec support
Date: Sun, 16 Oct 2022 04:15:13 +0000
Message-ID: <196234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196234
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Currently, freac, while launchable, is more or less useless, as none of the codecs that are offered on other distros or the flatpak are available, only "meh! multi encoder hub" which doesnt even work either. 



### Expected behavior
Multiple codecs are available for use.

### Notify maintainers
@SCOTT-HAMILTON @shamilton 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/196234
