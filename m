From: "rafaelsoaresbr" <rafaelsoaresbr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openvpn3 won't work with glib:2-2.76 or superior
Date: Sun, 04 Jun 2023 23:53:05 +0000
Message-ID: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986
X-GitHub-Login: rafaelsoaresbr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
openvpn3 won't work with glib:2-2.76 or superior

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@system:~]$ openvpn3 config-start --name myconfig
ERROR ** Failed to disconnect tunnel (object does not exist)
```

### Expected behavior
openvpn3 should establish connection.

### Additional context
https://github.com/OpenVPN/openvpn3-linux/issues/171
https://discussion.fedoraproject.org/t/dsommers-openvpn3/4024

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.533.c37ca420157`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235986
