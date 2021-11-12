From: "maelp" <maelp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install flutter on osX
Date: Fri, 12 Nov 2021 23:34:13 +0000
Message-ID: <145701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145701
X-GitHub-Login: maelp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'd like to install flutter on osX

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.flutter

### Expected behavior
Install flutter

### Screenshots
```
warning: name collision in input Nix expressions, skipping '/Users/primet/.nix-defexpr/channels_root/home-manager'
installing 'flutter-2.5.1'
error: unsupported version/system: 2.14.2/x86_64-darwin
(use '--show-trace' to show detailed location information)
```

### Notify maintainers
@babariviere @ericdallo @thiagokokada 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(primet): `"home-manager-21.05"`
 - channels(root): `"darwin, home-manager-21.05, nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145701
