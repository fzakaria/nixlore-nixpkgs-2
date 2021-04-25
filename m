From: "olimorris" <olimorris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vls: init at 0.7.2
Date: Sun, 25 Apr 2021 13:42:35 +0000
Message-ID: <120599.patch.1690fff4b590@nixpkgs.nixlore.dev>
In-Reply-To: <120599@nixpkgs.nixlore.dev>
References: <120599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120599/commits/1690fff4b5908ee6dde84693b16c78ec9f2c7f14
X-GitHub-Login: olimorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

vue-language-server is now deprecated and should be replaced by vls.

See: https://www.npmjs.com/package/vue-language-server
---
 .../node-packages/node-packages.json          |    1 +
 .../node-packages/node-packages.nix           | 4127 +++++++++--------
 2 files changed, 2216 insertions(+), 1912 deletions(-)

[nixlore: this patch is 380707 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/1690fff4b5908ee6dde84693b16c78ec9f2c7f14.patch
