From: "ewwhash" <ewwhash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wrangler is broken
Date: Thu, 01 Jun 2023 05:39:23 +0000
Message-ID: <235329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235329
X-GitHub-Login: ewwhash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Wrangler is broken on version 3.0.1

### Steps To Reproduce
nix shell nixpkgs#wrangler (latest flake)
wrangler dev
--> Error: spawn /nix/store/d70h3plhhzpx0wrn20dpyghi3nrp28wx-wrangler-3.0.1/lib/node_modules/wrangler/node_modules/@cloudflare/workerd-linux-64/bin/workerd ENOENT

### Expected behavior
wrangler dev should start the server

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1-zen1, NixOS, 23.11 (Tapir), 23.11.20230529.5e871d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(chebuya): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235329
