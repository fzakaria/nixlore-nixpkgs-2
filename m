From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/smartd: fix description for docbook
Date: Wed, 05 Aug 2020 23:09:04 +0000
Message-ID: <94757.patch.76afba9c2294@nixpkgs.nixlore.dev>
In-Reply-To: <94757@nixpkgs.nixlore.dev>
References: <94757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94757/commits/76afba9c2294594b0dd87850928f89946ebcfa67
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 8388527a268d..a3612be3cc23 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -135,7 +135,7 @@ in
             type = types.str;
             description = ''
               Sender of the notification messages.
-              Acts as the value of <literal>email</email> in the emails' <literal>From: ... <email></literal> field.
+              Acts as the value of <literal>email</literal> in the emails' <literal>From: ... </literal> field.
             '';
           };
 
