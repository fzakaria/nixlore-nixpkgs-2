From: "Gabriella Gonzalez" <Gabriel439@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update doc/builders/special/darwin-builder.section.md
Date: Mon, 02 Jan 2023 16:19:45 +0000
Message-ID: <208772.patch.0cbe359699dc@nixpkgs.nixlore.dev>
In-Reply-To: <208772@nixpkgs.nixlore.dev>
References: <208772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208772/commits/0cbe359699dc7262b7450a0e31ec17ccd4c539fc
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Winter <winter@winter.cafe>
---
 doc/builders/special/darwin-builder.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
index e303f4d446e0..3913b692498d 100644
--- a/doc/builders/special/darwin-builder.section.md
+++ b/doc/builders/special/darwin-builder.section.md
@@ -42,7 +42,7 @@ nixos login: builder (automatic login)
 [builder@nixos:~]$
 ```
 
-> Note: When you need to stop the VM, run `shutdown now` as the builder user.
+> Note: When you need to stop the VM, run `shutdown now` as the `builder` user.
 
 To delegate builds to the remote builder, add the following options to your
 `nix.conf` file:
