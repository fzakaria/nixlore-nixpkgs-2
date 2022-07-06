From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_logo: init at 6.0
Date: Wed, 06 Jul 2022 16:21:13 +0000
Message-ID: <179908.rc915032861@nixpkgs.nixlore.dev>
In-Reply-To: <179908.rc914810414@nixpkgs.nixlore.dev>
References: <179908@nixpkgs.nixlore.dev> <179908.rc914810414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179908#discussion_r915032861
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/linux-logo/default.nix b/pkgs/tools/misc/linux-logo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rev = version;
> +    sha256 = "sha256-q8QznEgnALJS//l7XXHZlq07pI2jCCm2USEU96rO8N0=";
> +  };
> +
> +  nativeBuildInputs = [ gettext ];
> +
> +  postPatch = ''
> +    sed -i configure \

Yes, but it doesn't allow using regexp like I can via `sed`. Anyway, I've found a way to remove `postPatch`.
