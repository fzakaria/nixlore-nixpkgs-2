From: "spiderbit" <spiderbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'NoneType' object error when trying to start webmacs
Date: Mon, 09 Aug 2021 13:46:37 +0000
Message-ID: <133259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133259
X-GitHub-Login: spiderbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to start webmacs I get errors like:`
'NoneType' object has no attribute 'windowFlags'`
or`
'NoneType' object has no attribute 'current_webview'`
if I add a url behind the command.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install webmacs
2. try to start it

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2329.348bc5de8bc (Okapi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(black): `"nixos-21.05.2329.348bc5de8bc"`
 - channels(root): `"nixos-21.05.2329.348bc5de8bc, unstable-21.05pre287596.ae1c8ede09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2329.348bc5de8bc (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(black): `"nixos-21.05.2329.348bc5de8bc"`
 - channels(root): `"nixos-21.05.2329.348bc5de8bc, unstable-21.05pre287596.ae1c8ede09b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/133259
