From: "Robert Hensing" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .github/labeler.yml: Add lib label
Date: Sat, 08 Jul 2023 13:05:01 +0000
Message-ID: <242279.patch.6ac252c041f6@nixpkgs.nixlore.dev>
In-Reply-To: <242279@nixpkgs.nixlore.dev>
References: <242279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242279/commits/6ac252c041f6cb38d7ad9f93a2714db09d20f04c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 6a60f23cfcd6..b62df03b3659 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -64,6 +64,9 @@
   - pkgs/build-support/kernel/**/*
   - pkgs/os-specific/linux/kernel/**/*
 
+"6.topic: lib":
+  - lib/**
+
 "6.topic: lua":
   - pkgs/development/interpreters/lua-5/**/*
   - pkgs/development/interpreters/luajit/**/*
