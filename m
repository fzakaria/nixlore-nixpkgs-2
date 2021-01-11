From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Mon, 11 Jan 2021 12:03:53 +0000
Message-ID: <108990.rc555000049@nixpkgs.nixlore.dev>
In-Reply-To: <108990.rc554788377@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.rc554788377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r555000049
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [ imake gccmakedep ];
> +  buildInputs = [ libX11 libXext ];
> +
> +  meta = with lib; {
> +    description = "Fast arcade game based on the fundamental law of body attraction";
> +    license = licenses.gpl2Plus;
> +    maintainers = [ maintainers.iblech ];
> +    homepage = "https://www.ucw.cz/~hubicka/koules/English/";

Oops, sorry, I missed that. Will do!
