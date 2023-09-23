From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.nixpkgs-check-by-name: remove unused dependency
Date: Sat, 23 Sep 2023 14:13:18 +0000
Message-ID: <256901.patch.6728e7a9ca08@nixpkgs.nixlore.dev>
In-Reply-To: <256901@nixpkgs.nixlore.dev>
References: <256901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256901/commits/6728e7a9ca0889e295b1fe5604cabef8a04f4d74
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like we are not using rowan directly
---
 pkgs/test/nixpkgs-check-by-name/Cargo.lock | 1 -
 pkgs/test/nixpkgs-check-by-name/Cargo.toml | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/test/nixpkgs-check-by-name/Cargo.lock b/pkgs/test/nixpkgs-check-by-name/Cargo.lock
index 3859d2b6e97c..7de89048a6eb 100644
--- a/pkgs/test/nixpkgs-check-by-name/Cargo.lock
+++ b/pkgs/test/nixpkgs-check-by-name/Cargo.lock
@@ -267,7 +267,6 @@ dependencies = [
  "lazy_static",
  "regex",
  "rnix",
- "rowan",
  "serde",
  "serde_json",
  "tempfile",
diff --git a/pkgs/test/nixpkgs-check-by-name/Cargo.toml b/pkgs/test/nixpkgs-check-by-name/Cargo.toml
index 003aab6d5842..abe98a79d0fe 100644
--- a/pkgs/test/nixpkgs-check-by-name/Cargo.toml
+++ b/pkgs/test/nixpkgs-check-by-name/Cargo.toml
@@ -5,7 +5,6 @@ edition = "2021"
 
 [dependencies]
 rnix = "0.11.0"
-rowan = "0.15.0"
 regex = "1.9.3"
 clap = { version = "4.3.23", features = ["derive"] }
 serde_json = "1.0.105"
