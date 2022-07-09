From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Sat, 09 Jul 2022 21:23:53 +0000
Message-ID: <176819.rc917309930@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc916750985@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc916750985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r917309930
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "LinusDierheimer";
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-OsK78irfO9r6pSEmlN6mFoKhQZgBqIYO8syj5AHH4IE=";
> +  };
> +
> +  nativeBuildInputs = [ cmake makeWrapper pkgconfig ];

AFAIK pkgconfig was an old name and is an alias. Maybe check aliases.nix?
