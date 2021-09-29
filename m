From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 13:39:02 +0000
Message-ID: <139829.rc718523788@nixpkgs.nixlore.dev>
In-Reply-To: <139829.rc718491408@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.rc718491408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718523788
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/rar/default.nix b/pkgs/tools/archivers/rar/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  version = "6.0.2";
> +
> +  src = fetchurl {
> +    url = "https://www.rarlab.com/rar/rarlinux-x64-${version}.tar.gz";
> +    sha256 = "sha256-WAvrUGCgfwI51Mo/RYSSF0OLPPrTegUCuDEsnBeR9uQ=";
> +  };
> +
> +  manSrc = fetchurl {

Is this really an issue though? I quite like to have those things so I can do package introspection to allow debugging.
