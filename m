From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: insync does not start
Date: Wed, 07 Jun 2023 13:55:41 +0000
Message-ID: <236365.c1580878356@nixpkgs.nixlore.dev>
In-Reply-To: <236365@nixpkgs.nixlore.dev>
References: <236365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236365#issuecomment-1580878356
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ git diff
diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
index 968770ecd0b..9ed431cf318 100644
--- a/pkgs/applications/networking/insync/default.nix
+++ b/pkgs/applications/networking/insync/default.nix
@@ -9,6 +9,7 @@
 , libvorbis
 , libdrm
 , libGL
+, libxkbcommon
 , wayland
 , libthai
 }:
@@ -52,6 +53,7 @@ let
       libvorbis
       libdrm
       libGL
+      libxkbcommon
       wayland
       libthai
     ];
```

Would you be able to test this patch yourself? Otherwise since I don't use wayland, I would need to find another time to test myself.,
