From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] doc/using/configuration: Add headers for config methods
Date: Mon, 14 Feb 2022 22:27:18 +0000
Message-ID: <160061.patch.12509621beb1@nixpkgs.nixlore.dev>
In-Reply-To: <160061@nixpkgs.nixlore.dev>
References: <160061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160061/commits/12509621beb161b16b5dca58e1fe8d06ea88e4a9
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/using/configuration.chapter.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
index c57fe5c64388..760875d9e1fd 100644
--- a/doc/using/configuration.chapter.md
+++ b/doc/using/configuration.chapter.md
@@ -14,6 +14,8 @@ Note that all this is checked during evaluation already, and the check includes
 
 Each of these criteria can be altered in the nixpkgs configuration.
 
+## Configure Nixpkgs for NixOS {#sec-configure-nixpkgs-for-nixos}
+
 The nixpkgs configuration for a NixOS system is set in the `configuration.nix`, as in the following example:
 
 ```nix
@@ -24,6 +26,8 @@ The nixpkgs configuration for a NixOS system is set in the `configuration.nix`,
 }
 ```
 
+## Configure user-invoked Nixpkgs {#sec-configure-nixpkgs-for-user}
+
 However, this does not allow unfree software for individual users. Their configurations are managed separately.
 
 A user's nixpkgs configuration is stored in a user-specific configuration file located at `~/.config/nixpkgs/config.nix`. For example:
