From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 12 Jul 2023 20:16:36 +0000
Message-ID: <243094.rc1261681355@nixpkgs.nixlore.dev>
In-Reply-To: <243094.rc1261542660@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.rc1261542660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1261681355
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage/server.nix b/pkgs/servers/homepage/server.nix
> @@ -0,0 +1,43 @@
> [...]
> +    cp -r .next/standalone $out
> +    cp -r public $out/public
> +
> +    mkdir -p $out/.next
> +    cp -r .next/static $out/.next/static
> +  '';
> +
> +  doDist = false;

Fixed :)
