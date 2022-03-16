From: "DerickEddington" <DerickEddington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] comixcursors: fix longDescription rendering
Date: Wed, 16 Mar 2022 22:42:34 +0000
Message-ID: <164508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164508
X-GitHub-Login: DerickEddington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Fixes #162844, by simply shortening the `longDescription` so it is readable as plain text.

###### Things done

- [x] `nix-build -A comixcursors.all` - The derivation is unchanged, so it still uses the same prebuilts from `cache.nixos.org`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/164508
base-commit: 0395086d0c2bb189f03985486a23cfedbdf8c940
