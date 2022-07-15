From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemstash: init at 2.1.0
Date: Fri, 15 Jul 2022 00:57:51 +0000
Message-ID: <162823.rc921721537@nixpkgs.nixlore.dev>
In-Reply-To: <162823.patch.94488809ac0d@nixpkgs.nixlore.dev>
References: <162823@nixpkgs.nixlore.dev> <162823.patch.94488809ac0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162823#discussion_r921721537
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gemstash/default.nix b/pkgs/development/tools/gemstash/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  pname = "gemstash";
> +  gemdir = ./.;
> +  exes = [ pname ];
> +
> +  passthru.updateScript = bundlerUpdateScript pname;
> +
> +  meta = with lib; {
> +    description = "Gemstash is both a cache for remote servers such as https://rubygems.org, and a private gem source.";

description should be like `A RubyGems.org cache and private gem server`
