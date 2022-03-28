From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.11] nixos/default.nix: Use extendModules
Date: Mon, 28 Mar 2022 22:19:44 +0000
Message-ID: <166148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166148
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fd49c116bcd256263c7aad8ca5d4b7fa10d4ca2)

**All good after this cherry-pick**


**Prior to this cherry-pick**
```
❯ nixos-generate --flake .#blacklion -f iso
warning: Git tree '/home/blaggacao/src/github.com/omegadilebo/config' is dirty
warning: Git tree '/home/blaggacao/src/github.com/omegadilebo/config' is dirty
error: attribute 'extendModules' missing

       at /nix/store/1jm8g1vhr2409fm4kl9cfwy93ks8grv5-nixos-generators/share/nixos-generator/nixos-generate.nix:18:5:

           17|   if flakeUri != null then
           18|     flakeSystem.extendModules {
             |     ^
           19|       modules = [ module formatConfig ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/166148
base-commit: 3d5a2e94b1f87d0029af31c282c7fda2392975e5
