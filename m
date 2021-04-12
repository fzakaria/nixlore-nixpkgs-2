From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Mon, 12 Apr 2021 11:05:58 +0000
Message-ID: <109146.rc611533642@nixpkgs.nixlore.dev>
In-Reply-To: <109146.rc611201941@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.rc611201941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r611533642
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sdlpop/default.nix b/pkgs/games/sdlpop/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Open-source port of Prince of Persia";
> +    homepage = "https://github.com/NagyD/SDLPoP";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ iblech ];
> +    platforms = platforms.unix;
> +    broken = stdenv.isDarwin;

The Makefile does contain some conditionals on Darwin, so I believe it is really broken.
