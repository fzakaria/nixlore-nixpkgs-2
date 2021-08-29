From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Add patch that fixes enableDebugging gnucash
Date: Sun, 29 Aug 2021 03:58:39 +0000
Message-ID: <135957.c907724938@nixpkgs.nixlore.dev>
In-Reply-To: <135957@nixpkgs.nixlore.dev>
References: <135957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135957#issuecomment-907724938
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure how I messed it up, should be ok now, 
```
applying patch /nix/store/l6wqyhjnabp8zavzjy6l79qv3gl4984f-b42052464ba9701a3d1834fc58fa0deb32ab9afe.patch
patching file gnucash/gnome-utils/gnc-tree-view-account.c
cat /nix/store/l6wqyhjnabp8zavzjy6l79qv3gl4984f-b42052464ba9701a3d1834fc58fa0deb32ab9afe.patch
--- a/gnucash/gnome-utils/gnc-tree-view-account.c
+++ b/gnucash/gnome-utils/gnc-tree-view-account.c
@@ -1676,7 +1676,7 @@
     GtkTreeSelection *selection;
     GtkTreePath *sp_account, *sp_start, *sp_end;
     GtkTreeIter si_account, si_start, si_end;
-    gboolean have_start, have_end;
+    gboolean have_start, have_end = FALSE;
```
