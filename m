From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arianna: init at 1.0.0
Date: Sun, 16 Apr 2023 17:32:07 +0000
Message-ID: <226105.rc1167981584@nixpkgs.nixlore.dev>
In-Reply-To: <226105.rc1167960522@nixpkgs.nixlore.dev>
References: <226105@nixpkgs.nixlore.dev> <226105.rc1167960522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226105#discussion_r1167981584
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/arianna/default.nix b/pkgs/applications/office/arianna/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +mkDerivation rec {
> +  pname = "arianna";
> +  version = "1.0.0";
> +
> +  src = fetchurl {
> +    url = "mirror://kde/stable/arianna/arianna-${version}.tar.xz";
> +    hash = "sha256-UZnetRo0ozBMCOoIz56qExv92uZ8dyaW5cgI835vARs=";
> +  };

I'm not sure which one is the preferred way really, which is why I was asking :)
I'll leave it to somebody more experienced in Nix to comment on.
