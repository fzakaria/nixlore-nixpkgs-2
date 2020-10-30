From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] entt: init at 3.5.2
Date: Fri, 30 Oct 2020 09:58:51 +0000
Message-ID: <102036.rc514985168@nixpkgs.nixlore.dev>
In-Reply-To: <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
References: <102036@nixpkgs.nixlore.dev> <102036.patch.5a17b0759e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102036#discussion_r514985168
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/entt/default.nix b/pkgs/development/libraries/entt/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "1p09p1wn8cbj17z83iyyy2498wy1gzyi2mmqi5i2cxglslbm6hy0";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/skypjack/entt;

Urls should be quoted (I think the plan is to deprecate the syntax for unquoted urls)
