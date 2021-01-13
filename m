From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abuse: init at 0.8
Date: Wed, 13 Jan 2021 16:38:17 +0000
Message-ID: <109064.rc556666712@nixpkgs.nixlore.dev>
In-Reply-To: <109064.rc555740525@nixpkgs.nixlore.dev>
References: <109064@nixpkgs.nixlore.dev> <109064.rc555740525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109064#discussion_r556666712
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/abuse/default.nix b/pkgs/games/abuse/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  nativeBuildInputs = [ copyDesktopItems ];
> +  buildInputs       = [ SDL SDL_mixer freepats ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Side-scroller action game that pits you against ruthless alien killers";
> +    homepage    = "http://abuse.zoy.org/";
> +    license     = with licenses; [ publicDomain gpl2Plus wtfpl unfree ];

Then I suggest marking the package as unfree, as per Debian discussion.
