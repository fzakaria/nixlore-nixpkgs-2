From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tic80: init at 1.0.2164
Date: Fri, 11 Nov 2022 00:02:26 +0000
Message-ID: <200597.rc1019716685@nixpkgs.nixlore.dev>
In-Reply-To: <200597.rc1019690845@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev> <200597.rc1019690845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597#discussion_r1019716685
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  };
> +
> +  meta = with lib; {
> +    description = "TIC-80 is a free and open source fantasy computer for making, playing and sharing tiny games.";
> +    homepage = "https://tic80.com";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ ];

Good point, I was waiting for another PR where I added myself to the maintainers list, but good point. Will do
