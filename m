From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] schleuder: init
Date: Wed, 23 Mar 2022 19:22:27 +0000
Message-ID: <162808.c1076733284@nixpkgs.nixlore.dev>
In-Reply-To: <162808@nixpkgs.nixlore.dev>
References: <162808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162808#issuecomment-1076733284
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/tools/security/schleuder-cli/default.nix b/pkgs/tools/security/schleuder-cli/default.nix
index d05d4f841df..e0ee2baa657 100644
--- a/pkgs/tools/security/schleuder-cli/default.nix
+++ b/pkgs/tools/security/schleuder-cli/default.nix
@@ -15,6 +15,8 @@ bundlerApp {
     "schleuder-cli"
   ];
 
+  installManpages = false;
+
   passthru.updateScript = bundlerUpdateScript "schleuder-cli";
 
   meta = with lib; {
```
