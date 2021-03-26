From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Bump (lib)sidplayfp
Date: Fri, 26 Mar 2021 13:39:55 +0000
Message-ID: <116826.rc602301369@nixpkgs.nixlore.dev>
In-Reply-To: <116826.patch.b85a2687bf58@nixpkgs.nixlore.dev>
References: <116826@nixpkgs.nixlore.dev> <116826.patch.b85a2687bf58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116826#discussion_r602301369
X-GitHub-Login: SuperSandro2000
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

```suggestion
    platforms = platforms.all;
```
