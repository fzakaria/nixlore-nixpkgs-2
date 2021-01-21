From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add cgit sub-service (v2)
Date: Thu, 21 Jan 2021 09:02:55 +0000
Message-ID: <110270.c764487882@nixpkgs.nixlore.dev>
In-Reply-To: <110270@nixpkgs.nixlore.dev>
References: <110270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110270#issuecomment-764487882
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, evaluation failed because you haven't added yourself to the maintainer list:
```patch
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10478,4 +10478,10 @@
     github = "zupo";
     githubId = 311580;
   };
+  afix-space = {
+    name = "<FILL ME IN>";
+    email = "<FILL ME IN>";
+    github = "afix-space";
+    githubId = 18408666;
+  };
 }
```
