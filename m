From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 26 Mar 2021 17:59:18 +0000
Message-ID: <116826.rc602491714@nixpkgs.nixlore.dev>
In-Reply-To: <116826.rc602301369@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.rc602301369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602491714
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sidplayfp/default.nix b/pkgs/applications/audio/sidplayfp/default.nix
> @@ -9,32 +11,33 @@
> [...]
>      description = "A SID player using libsidplayfp";
> -    homepage = "https://sourceforge.net/projects/sidplay-residfp/";
> +    homepage = "https://github.com/libsidplayfp/sidplayfp";
>      license = with licenses; [ gpl2Plus ];
> -    maintainers = with maintainers; [ dezgeg ];
> -    platforms = with platforms; linux;
> +    maintainers = with maintainers; [ dezgeg OPNA2608 ];
> +    platforms = with platforms; linux ++ windows;

I know how `platforms` and `broken` work, now you're just coming off as rude…

I'll add some WIP commits to test if/how well it works, I'll let you know when it's review-ready again.
