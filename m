From: "Icy-Thought" <icy-thought@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upscayl: license updated to agpl3Plus
Date: Tue, 13 Jun 2023 09:15:54 +0000
Message-ID: <237524.patch.315f20629613@nixpkgs.nixlore.dev>
In-Reply-To: <237524@nixpkgs.nixlore.dev>
References: <237524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237524/commits/315f2062961332d914e82c990e5741df7f3eac90
X-GitHub-Login: Icy-Thought
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/upscayl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/upscayl/default.nix b/pkgs/applications/graphics/upscayl/default.nix
index f4ec256aecb8..84d33fa741ae 100644
--- a/pkgs/applications/graphics/upscayl/default.nix
+++ b/pkgs/applications/graphics/upscayl/default.nix
@@ -36,7 +36,7 @@ in
       description = "Free and Open Source AI Image Upscaler";
       homepage = "https://upscayl.github.io/";
       maintainers = with maintainers; [icy-thought];
-      license = licenses.agpl3Only;
+      license = licenses.agpl3Plus;
       platforms = platforms.linux;
     };
   }
