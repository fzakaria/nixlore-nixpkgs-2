From: "tartavull" <tartavull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: 'xlibs' has been renamed to/replaced by 'xorg'
Date: Wed, 12 Oct 2022 21:17:56 +0000
Message-ID: <195725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195725
X-GitHub-Login: tartavull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't update my system any longer :/

```
tartavull@nixos ~> sudo nixos-rebuild switch
building Nix...
building the system configuration...
error: 'xlibs' has been renamed to/replaced by 'xorg'
(use '--show-trace' to show detailed location information)
```

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.50, NixOS, 21.11 (Porcupine), 21.11.337975.eabc3821918`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(tartavull): `"unstable-22.11pre405756.21de2b973f9, nixos-22.11pre405560.2da64a81275"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/195725
