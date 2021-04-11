From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdlpop: init at 1.21
Date: Sun, 11 Apr 2021 15:05:33 +0000
Message-ID: <109146.rc611201941@nixpkgs.nixlore.dev>
In-Reply-To: <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
References: <109146@nixpkgs.nixlore.dev> <109146.patch.7d927c544869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109146#discussion_r611201941
X-GitHub-Login: AndersonTorres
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

Is this really broken, or it is merely "not made for Darwin"? Anyway I will merge this.
