From: "joee" <joee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `command-not-found` database entry for `dig` is incorrect
Date: Wed, 14 Sep 2022 18:28:44 +0000
Message-ID: <191221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191221
X-GitHub-Login: joee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `command-not-found` database entry for `dig` is incorrect.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-shell -p bind
$ dig example.com
The program 'dig' is not in your PATH. You can make it available in an
ephemeral shell by typing:
  nix-shell -p bind

$ nix-shell -p dnsutils
$ type dig
dig is /nix/store/670wb9zzc339pfkrba5rvi262iari987-bind-9.18.3-dnsutils/bin/dig
```

### Expected behavior
I expected the system to tell me to use `dnsutils`.

### Notify maintainers
@lovesegfault

### Metadata
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.05 (Quokka), 22.05.3050.d86a4619b7e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191221
