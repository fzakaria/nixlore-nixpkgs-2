From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.gtts: 2.2.1 -> 2.2.2
Date: Mon, 08 Feb 2021 15:54:43 +0000
Message-ID: <112380.c775247698@nixpkgs.nixlore.dev>
In-Reply-To: <112380@nixpkgs.nixlore.dev>
References: <112380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112380#issuecomment-775247698
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm I can't seem to suggest a change outside the view of the patch nor push to the PR branch.

Can you include the following commit in the pull request? Thanks!
```patch
From 4fcdc76f9087915f24f32a05d5bd9798727bf56a Mon Sep 17 00:00:00 2001
From: Renato Alves <alves.rjc@gmail.com>
Date: Mon, 8 Feb 2021 16:50:37 +0100
Subject: [PATCH] python37Packages.gtts: Add changelog link

---
 pkgs/development/python-modules/gtts/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gtts/default.nix b/pkgs/development/python-modules/gtts/default.nix
index 55486ed7dd6..f3e8162b714 100644
--- a/pkgs/development/python-modules/gtts/default.nix
+++ b/pkgs/development/python-modules/gtts/default.nix
@@ -47,6 +47,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A Python library and CLI tool to interface with Google Translate text-to-speech API";
     homepage = "https://gtts.readthedocs.io";
+    changelog = "https://gtts.readthedocs.io/en/latest/changelog.html";
     license = licenses.mit;
     maintainers = with maintainers; [ unode ];
   };
-- 
2.29.2
```
