From: "phaitonican" <phaitonican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Lutris: ntlm_auth error
Date: Mon, 25 Jul 2022 12:51:13 +0000
Message-ID: <182813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182813
X-GitHub-Login: phaitonican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ntlm_auth: /home/cenk/.local/share/lutris/runtime/Ubuntu-18.04-x86_64/libjansson.so.4: no version information available (required by /nix/store/vkmwymdwyjwgmpr1f2zs6mlh54g1pl39-samba-4.15.5/lib/samba/libcommon-auth-samba4.so)`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download Lutris
2. Download League of Legends
3. Start League of Legends

### Expected behavior
Password Popup

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.07 MiB download, 0.34 MiB unpacked):
  /nix/store/523zlfzypzcr969p058i6lcgfmg889d5-stdenv-linux
  /nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev
copying path '/nix/store/qx63l5swii7wll35xfgj7jqhycf9iy19-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/523zlfzypzcr969p058i6lcgfmg889d5-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.13, NixOS, 22.11 (Raccoon), 22.11pre393800.e494a908e88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(cenk): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182813
