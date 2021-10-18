From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd: enable oomd by default
Date: Mon, 18 Oct 2021 21:50:46 +0000
Message-ID: <142149.patch.171f29bff4dc@nixpkgs.nixlore.dev>
In-Reply-To: <142149@nixpkgs.nixlore.dev>
References: <142149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142149/commits/171f29bff4dc926e191edb17fa05ca45c9f3df48
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 446aa73609ba..6048f6ce4378 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -82,7 +82,7 @@
 , withMachined ? true
 , withNetworkd ? true
 , withNss ? true
-, withOomd ? false
+, withOomd ? true
 , withPCRE2 ? true
 , withPolkit ? true
 , withPortabled ? false
