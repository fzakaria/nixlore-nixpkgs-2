From: "Ingo Blechschmidt" <iblech@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttyd: compile frontend instead of using prebuilt binary
Date: Thu, 28 Jan 2021 02:34:56 +0000
Message-ID: <110978.patch.9a71251fd2cf@nixpkgs.nixlore.dev>
In-Reply-To: <110978@nixpkgs.nixlore.dev>
References: <110978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110978/commits/9a71251fd2cfc935d6007be54199927fed2621cf
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ttyd/default.nix |   42 +-
 pkgs/servers/ttyd/update.sh   |   10 +
 pkgs/servers/ttyd/yarn.nix    | 9621 +++++++++++++++++++++++++++++++++
 3 files changed, 9667 insertions(+), 6 deletions(-)
 create mode 100755 pkgs/servers/ttyd/update.sh
 create mode 100644 pkgs/servers/ttyd/yarn.nix

[nixlore: this patch is 368002 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/ttyd/default.nix b/pkgs/servers/ttyd/default.nix
diff --git a/pkgs/servers/ttyd/update.sh b/pkgs/servers/ttyd/update.sh
diff --git a/pkgs/servers/ttyd/yarn.nix b/pkgs/servers/ttyd/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/9a71251fd2cfc935d6007be54199927fed2621cf.patch
