From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buku is broken on 756962e87f4b1fa6c954543abcca50051b38309a
Date: Mon, 26 Jul 2021 20:00:29 +0000
Message-ID: <131607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131607
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Update in SQLAlchemy has broken flask-admin, which in turn breaks build of buku due to failing flask-admin test. Relevant issue:
https://github.com/sqlalchemy/sqlalchemy/issues/6065

### Steps To Reproduce
Steps to reproduce the behavior:
1. Pin nixpkgs to 756962e87f4b1fa6c954543abcca50051b38309a
2. Try to install buku

### Expected behavior
Buku is successfully installed

### Notify maintainers
@matthiasbeyer @Infinisil @Ma27 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
; nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.0, NixOS, 21.11.20210706.036dc0c (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05pre291486.900115a4f7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131607
