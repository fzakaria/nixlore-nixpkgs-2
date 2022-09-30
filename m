From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autossh ignores its arguments
Date: Fri, 30 Sep 2022 14:57:00 +0000
Message-ID: <193724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193724
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`autossh` ignores its arguments; it behaves as if it has received no arguments at all.

### Steps To Reproduce
Type `autossh <host>` where `ssh <host>` works.  The program ends with RC 1 and prints the help.

### Expected behavior
connection to `<host>`.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.214, NixOS, 22.05 (Quokka), 22.05.3328.0c97cb06a5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(jk): `""`
 - channels(root): `"nixos-22.05.3328.0c97cb06a5b, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193724
