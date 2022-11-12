From: "dlip" <dlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Sat, 12 Nov 2022 22:20:07 +0000
Message-ID: <200788.rc1020812828@nixpkgs.nixlore.dev>
In-Reply-To: <200788.rc1020674808@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.rc1020674808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1020812828
X-GitHub-Login: dlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "csapIeVB0FrLnmtUmLrRe8y54xmK50X30CV476DXEZI=";
> +  };
> +in
> +buildGoModule {
> +  pname = "turbo";
> +  version = "1.6.3";
> +
> +  src = "${src}/cli";

Inlined fetchFromGitHub
