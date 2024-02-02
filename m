From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 15:00:43 +0000
Message-ID: <253132.rc1476170317@nixpkgs.nixlore.dev>
In-Reply-To: <253132.rc1475464941@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev> <253132.rc1475464941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1476170317
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/trrntzip/default.nix b/pkgs/tools/archivers/trrntzip/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/0-wiz-0/trrntzip";
> +    license = with licenses; [
> +      # "This software includes code from minizip, which is part of zlib"
> +      licenses.zlib
> +
> +      gpl2Plus
> +    ];
> +    platforms = platforms.linux;

I believe the docs you linked have to do with testing before merge requests. I think the default is to mark supported platforms as either specified upstream, or what we suspect it will run on. I'm on mobile atm, but I'll see if I can find some docs about this later
