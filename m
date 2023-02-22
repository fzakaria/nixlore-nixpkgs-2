From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mako: Missing jq dependency for makoctl utility
Date: Wed, 22 Feb 2023 22:16:29 +0000
Message-ID: <217756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217756
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some features of makoctl require `jq` to work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `makoctl mode -s something`

### Expected behavior
Mako would switch to a different mode

### Output
```
/nix/store/pcc8gqyj9v8i0y6d92l063hha7kzpvfd-mako-1.7.1/bin/.makoctl-wrapped: jq is required to use this command
```

### Additional context
N/A

### Notify maintainers

@dywedir @Synthetica9

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12-zen1, NixOS, 23.05 (Stoat), 23.05.20230221.d0d5525`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(scrumplex): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217756
