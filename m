From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Sat, 09 Jul 2022 18:48:58 +0000
Message-ID: <180299.rc917297478@nixpkgs.nixlore.dev>
In-Reply-To: <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.patch.63a859c83514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r917297478
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +      shortName = "linux";
> +      sha256 = "038w54yyk94042hg27hfm49w12xsg8wh0skza9l9iybvc9qlvh2i";
> +    };
> +  };
> +  dist = dists.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
> +in
> +stdenvNoCC.mkDerivation rec {
> +  version = "0.1.1";

The latest version right now is 0.1.2
