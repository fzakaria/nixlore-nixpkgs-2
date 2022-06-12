From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] krita: 5.0.6 -> 5.0.8
Date: Sun, 12 Jun 2022 13:30:57 +0000
Message-ID: <177393.rc895175125@nixpkgs.nixlore.dev>
In-Reply-To: <177393.patch.c602569c9de4@nixpkgs.nixlore.dev>
References: <177393@nixpkgs.nixlore.dev> <177393.patch.c602569c9de4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177393#discussion_r895175125
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/generic.nix b/pkgs/applications/graphics/krita/generic.nix
> @@ -54,16 +54,14 @@ mkDerivation rec {
> [...]
> +    qtWrapperArgs+=(--prefix PYTHONPATH : "$PYTHONPATH")
>    '';
>  
>    meta = with lib; {
>      description = "A free and open source painting application";
>      homepage = "https://krita.org/";
> -    maintainers = with maintainers; [ abbradar sifmelcara ];
> +    maintainers = with maintainers; [ abbradar sifmelcara nek0];

missing space between '0' and ']'
