From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gitea: starts with a installation wizzard instead of beeing fully provisioned.
Date: Wed, 05 Aug 2020 19:17:33 +0000
Message-ID: <94751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94751
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When updating the system configuration with nixops, a file is created `/var/data/gitea/custom/conf/app.ini` with this configuration:
```
[security]
INTERNAL_TOKEN = ...
```
**To Reproduce**
Rarely reproduced

**Notify maintainers**
@aanderse @c0deaddict @Mic92 @kolaente

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.11-hardened, NixOS, 20.09.git.48d464cf76c (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-20.09pre236408.43dd81b3fe8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

It is possible to remove preStart section ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94751
