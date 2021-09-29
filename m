From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rar: init at 6.0.2
Date: Wed, 29 Sep 2021 13:05:42 +0000
Message-ID: <139829.rc718491408@nixpkgs.nixlore.dev>
In-Reply-To: <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
References: <139829@nixpkgs.nixlore.dev> <139829.patch.316bc514fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139829#discussion_r718491408
X-GitHub-Login: SuperSandro2000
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

Please move this to a let in that we do not generate an ENV out of it.
