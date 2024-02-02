From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trrntzip: init at 1.1
Date: Fri, 02 Feb 2024 03:01:12 +0000
Message-ID: <253132.rc1475463735@nixpkgs.nixlore.dev>
In-Reply-To: <253132@nixpkgs.nixlore.dev>
References: <253132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253132#discussion_r1475463735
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

Could you add yourself as maintainer?

```suggestion
    platforms = platforms.linux;
    maintainers = with maintainers; [ TheBrainScrambler ];
```
