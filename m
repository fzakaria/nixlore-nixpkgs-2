From: "x3rAx" <x3rAx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ksnip: init at 1.9.1
Date: Sun, 19 Sep 2021 09:23:48 +0000
Message-ID: <138064.rc711713800@nixpkgs.nixlore.dev>
In-Reply-To: <138064.rc711709886@nixpkgs.nixlore.dev>
References: <138064@nixpkgs.nixlore.dev> <138064.rc711709886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138064#discussion_r711713800
X-GitHub-Login: x3rAx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +      - Tabs for screenshots and images.
> +      - Open existing images via dialog, drag-and-drop or paste from clipboard.
> +      - Run as single instance application (secondary instances send cli parameter to primary instance).
> +      - Pin screenshots in frameless windows that stay atop other windows.
> +      - User-defined actions for taking screenshot and post-processing.
> +      - Many configuration options.
> +    '';
> +    license = licenses.gpl2;

Thanks for the hint, I didn't see the deprecated flag there.

When would I use GPL2-or-later rather than GPL2-only (or another more specific version)?
