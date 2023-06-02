From: "Arya-Elfren" <Arya-Elfren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnat doesn't work with `nix run`
Date: Fri, 02 Jun 2023 13:25:56 +0000
Message-ID: <235585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235585
X-GitHub-Login: Arya-Elfren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

gnat doesn't work with `nix run`

### Steps To Reproduce

```
$ nix run nixpkgs/master#gnat
error: unable to execute '/nix/store/9nkdq2l35fq1pwjvisw7c65majwpq9hl-gnat-wrapper-12.2.0/bin/gnat-wrapper': No such file or directory
```

### Expected behavior

Same as when I make a shell and run it manually:
```console
$ nix-shell -p gnat
$ gnat
// works
```
or
```console
$ nix shell nixpkgs/master#gnat
$ gnat
// works
```

### Notify maintainers

@Synthetica9 @vcunat @Ericson2314 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.13, NixOS, 23.05 (Stoat), 23.05.20230531.3a70dd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235585
