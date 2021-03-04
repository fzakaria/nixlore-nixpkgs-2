From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_julia-mono_0.022_=E2=86=92_0.034?=
Date: Thu, 04 Mar 2021 01:23:33 +0000
Message-ID: <114627.rc586941199@nixpkgs.nixlore.dev>
In-Reply-To: <114627.rc584272060@nixpkgs.nixlore.dev>
References: <114627@nixpkgs.nixlore.dev> <114627.rc584272060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114627#discussion_r586941199
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
> @@ -14,9 +15,12 @@ in fetchzip {
>  
>    meta = {
>      description = "A monospaced font for scientific and technical computing";
> +    longDescription = ''
> +      JuliaMono is a monospaced typeface designed for use in text editing environments that require a wide range of specialist and technical Unicode characters. It was intended as a fun experiment to be presented at the 2020 JuliaCon conference in Lisbon, Portugal (which of course didn’t physically happen in Lisbon, but online).
> +    '';
>      maintainers = with lib.maintainers; [ suhr ];
>      platforms = with lib.platforms; all;

More like a little cleanup. Going to put this into my clean collection.
