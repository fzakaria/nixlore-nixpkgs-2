From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pulsar: binary not found
Date: Tue, 11 Apr 2023 15:21:09 +0000
Message-ID: <225755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225755
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

```
[davidak@gaming:~]$ nix run nixpkgs#pulsar
error: unable to execute '/nix/store/apvf9nj79kvvh6j23qzlawxhzlxwjhc2-Pulsar-1.103.0/bin/Pulsar': No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

### Expected behavior

just run it

### Additional context

Change the package name to lowercase to match the binary.

This is also required by policy:

>The pname and the version attribute must not contain uppercase letters — e.g., "mplayer" instead of“MPlayer”`.

https://nixos.org/manual/nixpkgs/stable/#sec-package-naming

### Notify maintainers

@colamaroro

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 22.11 (Raccoon), 22.11.3408.a575c243c23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-22.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/225755
