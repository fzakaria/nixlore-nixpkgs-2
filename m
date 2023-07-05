From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonmail-bridge Get version_linux.json context canceled error
Date: Wed, 05 Jul 2023 23:00:45 +0000
Message-ID: <241787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241787
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running `protonmail-bridge`, it gives the following error:

```
ERRO[Jul  5 15:56:24.979] Get "https://proton.me/download/bridge/version_linux.json": context canceled, Attempt 1 
FATA[Jul  5 15:56:24.979] no frontend specified, use --cli, --grpc or --noninteractive 
```

I may have missed something, but I've looked through both nixpkgs issues and upstream and couldn't find another instance of this. Any ideas what's going wrong?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `protonmail-bridge`
2. Run `protonmail-bridge`

### Expected behavior
Proton Mail Bridge runs without errors.

### Notify maintainers

@mrfreezeex

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[elnu@elnu:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.0, NixOS, 23.11 (Tapir), 23.11.20230701.645ff62`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/241787
