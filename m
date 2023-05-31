From: "nickgerace" <nickgerace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: reindeer: use the new `Cargo.lock` file instead of patching/generating our own
Date: Wed, 31 May 2023 23:08:07 +0000
Message-ID: <235286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235286
X-GitHub-Login: nickgerace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`reindeer` now has an available `Cargo.lock` file (https://github.com/facebookincubator/reindeer/commit/33ab6845fb9b0cb76a5ea734379d6469b0ee1aa1). There are two implications here:

1. `reindeer` should no longer use a generated/patched lockfile
2. We can use `nix-update-script` now because https://github.com/Mic92/nix-update/issues/164 is avoided (which means the custom `update.sh` can be deleted as well)

### Steps to reproduce

n/a

## Technical details

n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235286
