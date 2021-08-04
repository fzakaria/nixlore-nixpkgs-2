From: =?utf-8?q?Milan_P=C3=A4ssler?= <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] element-desktop: build native modules
Date: Wed, 04 Aug 2021 08:32:33 +0000
Message-ID: <132633.patch.8f4de0d0ec4e@nixpkgs.nixlore.dev>
In-Reply-To: <132633@nixpkgs.nixlore.dev>
References: <132633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132633/commits/8f4de0d0ec4e4ba9d4863cde6def975198bcc3b7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 55682979d29a956c05a17b29fa330fba59b76ca0)
---
 .../element/element-desktop.nix               |    7 +
 .../element/keytar/default.nix                |   41 +
 .../element/keytar/update.sh                  |   19 +
 .../element/keytar/yarn.lock                  | 2531 +++++++++
 .../element/keytar/yarn.nix                   | 2869 +++++++++++
 .../element/seshat/default.nix                |   44 +
 .../element/seshat/update.sh                  |   16 +
 .../element/seshat/yarn.nix                   | 4557 +++++++++++++++++
 8 files changed, 10084 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/element/keytar/default.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/element/keytar/update.sh
 create mode 100644 pkgs/applications/networking/instant-messengers/element/keytar/yarn.lock
 create mode 100644 pkgs/applications/networking/instant-messengers/element/keytar/yarn.nix
 create mode 100644 pkgs/applications/networking/instant-messengers/element/seshat/default.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/element/seshat/update.sh
 create mode 100644 pkgs/applications/networking/instant-messengers/element/seshat/yarn.nix

[nixlore: this patch is 392309 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/default.nix b/pkgs/applications/networking/instant-messengers/element/keytar/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/update.sh b/pkgs/applications/networking/instant-messengers/element/keytar/update.sh
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/yarn.lock b/pkgs/applications/networking/instant-messengers/element/keytar/yarn.lock
diff --git a/pkgs/applications/networking/instant-messengers/element/keytar/yarn.nix b/pkgs/applications/networking/instant-messengers/element/keytar/yarn.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/default.nix b/pkgs/applications/networking/instant-messengers/element/seshat/default.nix
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/update.sh b/pkgs/applications/networking/instant-messengers/element/seshat/update.sh
diff --git a/pkgs/applications/networking/instant-messengers/element/seshat/yarn.nix b/pkgs/applications/networking/instant-messengers/element/seshat/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/8f4de0d0ec4e4ba9d4863cde6def975198bcc3b7.patch
