From: "Jean-Paul Calderone" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix typo in the GitLab smtp auth options docs
Date: Sun, 14 Feb 2021 14:57:27 +0000
Message-ID: <113121.patch.93380235771a@nixpkgs.nixlore.dev>
In-Reply-To: <113121@nixpkgs.nixlore.dev>
References: <113121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113121/commits/93380235771ae4959a419b7b227a8ad652944d72
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/gitlab.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index de4d1bf1987a..61faeab7d321 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -454,7 +454,7 @@ in {
         authentication = mkOption {
           type = with types; nullOr str;
           default = null;
-          description = "Authentitcation type to use, see http://api.rubyonrails.org/classes/ActionMailer/Base.html";
+          description = "Authentication type to use, see http://api.rubyonrails.org/classes/ActionMailer/Base.html";
         };
 
         enableStartTLSAuto = mkOption {
