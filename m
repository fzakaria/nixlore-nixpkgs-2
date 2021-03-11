From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] openssh: 8.4p1 -> 8.5p1 and refactor
Date: Thu, 11 Mar 2021 13:04:57 +0000
Message-ID: <115012.rc592342902@nixpkgs.nixlore.dev>
In-Reply-To: <115012.patch.c99c4998fd92@nixpkgs.nixlore.dev>
References: <115012@nixpkgs.nixlore.dev> <115012.patch.c99c4998fd92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115012#discussion_r592342902
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/ssh-keysign-8.5.patch b/pkgs/tools/networking/openssh/ssh-keysign-8.5.patch
> @@ -0,0 +1,24 @@
> [...]
> +index cb44caa4..354fdf05 100644
> +--- a/pathnames.h
> ++++ b/pathnames.h
> +@@ -124,7 +124,7 @@
> + 
> + /* Location of ssh-keysign for hostbased authentication */
> + #ifndef _PATH_SSH_KEY_SIGN
> +-#define _PATH_SSH_KEY_SIGN		"/usr/libexec/ssh-keysign"

Shouldn't we put `$out/bin/ssh-keysign` here eventually?
