From: "thblt" <thblt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: init at 1.5.1
Date: Thu, 28 Oct 2021 09:42:36 +0000
Message-ID: <143160.rc738221066@nixpkgs.nixlore.dev>
In-Reply-To: <143160.rc737836414@nixpkgs.nixlore.dev>
References: <143160@nixpkgs.nixlore.dev> <143160.rc737836414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143160#discussion_r738221066
X-GitHub-Login: thblt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    "METAINFODIR=/share/metainfo"
> +    "ICONSDIR=/share/auto-multiple-choice/icons"
> +    "APPICONDIR=/share/icons/hicolor"
> +    "LOCALEDIR=/share/locale"
> +    "MODELSDIR=/share/auto-multiple-choice/models"
> +    "DOCDIR=/share/doc/auto-multiple-choice"
> +    "SHARED_MIMEINFO_DIR=/share/mime/packages"
> +    "LANG_GTKSOURCEVIEW_DIR=/share/gtksourceview-4/language-specs"

The maintainer [will accept](https://gitlab.com/jojo_boulix/auto-multiple-choice/-/merge_requests/25#note_716504768) a NixOS-specific Makefile config upstream. This mess of paths will thus remain here only for the initial version, and should be replaced by a single `AMCCONF=nix` in the next.
