From: "fitzgibbon" <fitzgibbon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-inform7: init at unstable-2021-04-06
Date: Wed, 12 May 2021 15:38:20 +0000
Message-ID: <122642.rc631157317@nixpkgs.nixlore.dev>
In-Reply-To: <122642.rc630813146@nixpkgs.nixlore.dev>
References: <122642@nixpkgs.nixlore.dev> <122642.rc630813146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122642#discussion_r631157317
X-GitHub-Login: fitzgibbon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/gnome-inform7/default.nix b/pkgs/applications/editors/gnome-inform7/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +  buildInputs = [
> +    gettext
> +    libossp_uuid
> +    gnome3.gtk
> +    gnome3.gtksourceview
> +    gnome3.gspell
> +    webkit
> +    gtkspell3

No, it only required gspell. I had left in gtkspell by mistake, sorry! Removed.
