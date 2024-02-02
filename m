From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 13:20:52 +0000
Message-ID: <253132.rc1476053659@nixpkgs.nixlore.dev>
In-Reply-To: <253132.rc1475464941@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev> <253132.rc1475464941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1476053659
X-GitHub-Login: TheBrainScrambler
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

I've always thought that `meta.platforms` is for platforms that were tested, and not for those that may work in theory. https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#built-on-platforms
