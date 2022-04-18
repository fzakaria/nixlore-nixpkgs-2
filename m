From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: init at 5.7.15
Date: Mon, 18 Apr 2022 23:32:45 +0000
Message-ID: <169120.rc852483018@nixpkgs.nixlore.dev>
In-Reply-To: <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
References: <169120@nixpkgs.nixlore.dev> <169120.patch.24b40a255c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169120#discussion_r852483018
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    chmod +x $out/bin/umoria
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://umoria.org/";
> +    description = "The Dungeons of Moria is a single player dungeon simulation originally written by Robert Alan Koeneke, with its first public release in 1983. The game was originally developed using VMS Pascal before being ported to the C language by James E. Wilson in 1988, and released a Umoria.";
> +    maintainers = [ maintainers.aciceri ];
> +    license = licenses.gpl3;

`gpl3Plus`.
