From: "me00001" <me00001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: paper-note
Date: Wed, 03 May 2023 09:50:04 +0000
Message-ID: <229634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229634
X-GitHub-Login: me00001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. be in nixos-unstable
2. upgrade
3. paper-note build will failed

### Build log
https://paste.dismail.de/?091debc65105071e#f44XkR9Wsshiirpur7g1q5ALJpvs3M4rtvT7HX2VjZn

### Additional context

Add any other context about the problem here.

### Notify maintainers
@ocfox
@j0lol
[me@j0.lol](mailto:me@j0.lol)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.26, NixOS, 23.05 (Stoat), 23.05pre478652.937a9d1ee7b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(suliman): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229634
