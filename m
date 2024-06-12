From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advanced-rest-client: init at 17.0.9
Date: Wed, 12 Jun 2024 13:56:52 +0000
Message-ID: <247651.rc1636516411@nixpkgs.nixlore.dev>
In-Reply-To: <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
References: <247651@nixpkgs.nixlore.dev> <247651.patch.7dfc6224fabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247651#discussion_r1636516411
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advanced-rest-client/package.nix b/pkgs/by-name/ad/advanced-rest-client/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    hash = "sha256-BGHrhv+tfuczlkpSfBuF4GFURU9lVjHXvvXqWxEVd9U=";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 { inherit pname version src; };
> +
> +  extraInstallCommands = ''
> +    mkdir -p $out/share
> +    cp -rt $out/share ${desktopItem}/share/applications

Use copyDekstopItems for this instead
