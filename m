From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterspades: init at 0.1.5
Date: Thu, 13 Jul 2023 20:56:16 +0000
Message-ID: <228973.rc1263047092@nixpkgs.nixlore.dev>
In-Reply-To: <228973.rc1263031310@nixpkgs.nixlore.dev>
References: <228973@nixpkgs.nixlore.dev> <228973.rc1263031310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228973#discussion_r1263047092
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/betterspades/default.nix b/pkgs/games/betterspades/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +    ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Ace of Spades 0.75 client targeted at low end systems";
> +    homepage = "https://github.com/xtreme8000/BetterSpades/";
> +    license = licenses.gpl3;

The problem is that I don't understand what license it is, "plus" or "only"
