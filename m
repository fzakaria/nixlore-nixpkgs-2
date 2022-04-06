From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 00:54:33 +0000
Message-ID: <108990.rc843374229@nixpkgs.nixlore.dev>
In-Reply-To: <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r843374229
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  buildInputs = [ libX11 libXext ];
> +
> +  meta = with lib; {
> +    description = "Fast arcade game based on the fundamental law of body attraction";
> +    platforms = platforms.linux;
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.iblech ];
> +    homepage = "https://www.ucw.cz/~hubicka/koules/English/";

Move to the top of this list.
