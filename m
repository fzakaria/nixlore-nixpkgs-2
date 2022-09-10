From: "Andriyansyah Nurrachman" <58850480+LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fusuma: Revert harcoded `Gemfile`
Date: Sat, 10 Sep 2022 16:06:57 +0000
Message-ID: <190696.patch.73f6b8945f22@nixpkgs.nixlore.dev>
In-Reply-To: <190696@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696/commits/73f6b8945f222e63e9531fd29efa29bbf5c2df4c
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/fusuma/Gemfile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
index 7bb1d574fd69..d748dc05815c 100644
--- a/pkgs/tools/inputmethods/fusuma/Gemfile
+++ b/pkgs/tools/inputmethods/fusuma/Gemfile
@@ -1,2 +1,2 @@
 source 'https://rubygems.org'
-gem 'fusuma', '2.4.1'
+gem 'fusuma'
