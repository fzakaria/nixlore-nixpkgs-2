From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjson: init at 1.7.14
Date: Sat, 19 Dec 2020 15:34:12 +0000
Message-ID: <107169.rc546250888@nixpkgs.nixlore.dev>
In-Reply-To: <107169.rc546147826@nixpkgs.nixlore.dev>
References: <107169@nixpkgs.nixlore.dev> <107169.rc546147826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107169#discussion_r546250888
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cjson/default.nix b/pkgs/development/libraries/cjson/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/DaveGamble/cJSON";
> +    description = "Ultralightweight JSON parser in ANSI C ";
> +    license = licenses.mit;

How to have multiple licenses in a package in nixpkgs?
