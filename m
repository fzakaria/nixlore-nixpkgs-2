From: "hugosenari" <hugosenari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Misc changes
Date: Wed, 25 Jan 2023 15:32:17 +0000
Message-ID: <212123.rc1086793129@nixpkgs.nixlore.dev>
In-Reply-To: <212123.patch.e9c4598ccba3@nixpkgs.nixlore.dev>
References: <212123@nixpkgs.nixlore.dev> <212123.patch.e9c4598ccba3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212123#discussion_r1086793129
X-GitHub-Login: hugosenari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/wallutils/default.nix b/pkgs/tools/graphics/wallutils/default.nix
> @@ -1,57 +1,71 @@
> [...]
>      inherit (src.meta) homepage;
> -    license = licenses.bsd3;
> -    maintainers = with maintainers; [ ];
> -    platforms = platforms.linux;
> +    license = lib.licenses.bsd3;
> +    maintainers = [ lib.maintainers.AndersonTorres ];
> +    inherit (wayland.meta) platforms;
> +    badPlatforms = lib.platforms.darwin;

![image](https://user-images.githubusercontent.com/863299/214605171-edb69345-05f8-4a63-8607-82e0ea465a85.png)
