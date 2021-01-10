From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jumpnbump: init at 1.70-dev
Date: Sun, 10 Jan 2021 21:35:52 +0000
Message-ID: <108961.rc554626147@nixpkgs.nixlore.dev>
In-Reply-To: <108961.rc554619319@nixpkgs.nixlore.dev>
References: <108961@nixpkgs.nixlore.dev> <108961.rc554619319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108961#discussion_r554626147
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jumpnbump/default.nix b/pkgs/games/jumpnbump/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    owner = "LibreGames";
> +    repo = pname;
> +    rev = "b407deef1edcedf9a35dbe9d09b31e797b070bca";
> +    sha256 = "03as9k6dw5ms8i6prq53glfsk625npflqh9zzflybnr2ycvhjpkk";
> +  };
> +
> +  data = fetchzip {
> +    url = "https://mirandir.pagesperso-orange.fr/files/additional-levels.tar.xz";

Did so. Could you elaborate a bit (or toss me a pointer) on the advantages and disadvantages of each approach? I've seen both styles in nixpkgs and am unsure of their relative merits.
