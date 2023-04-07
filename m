From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] default withEmacs to !emacs.meta.broken
Date: Fri, 07 Apr 2023 07:07:23 +0000
Message-ID: <225111.patch.226fb5e40377@nixpkgs.nixlore.dev>
In-Reply-To: <225111@nixpkgs.nixlore.dev>
References: <225111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225111/commits/226fb5e40377e00528ff482c562d9145a4684045
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/mailreaders/notmuch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/mailreaders/notmuch/default.nix b/pkgs/applications/networking/mailreaders/notmuch/default.nix
index a39a762d631f..4ec3d2bb4bfe 100644
--- a/pkgs/applications/networking/mailreaders/notmuch/default.nix
+++ b/pkgs/applications/networking/mailreaders/notmuch/default.nix
@@ -13,7 +13,7 @@
 , ruby
 , testers
 , which, dtach, openssl, bash, gdb, man, git
-, withEmacs ? true
+, withEmacs ? !emacs.meta.broken
 , withRuby ? true
 , withSfsexp ? true # also installs notmuch-git, which requires sexp-support
 }:
