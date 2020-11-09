From: "zyansheep" <zyansheep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunar-client: init at version 2.4.0
Date: Mon, 09 Nov 2020 21:54:06 +0000
Message-ID: <103229.rc520144640@nixpkgs.nixlore.dev>
In-Reply-To: <103229.rc520115782@nixpkgs.nixlore.dev>
References: <103229@nixpkgs.nixlore.dev> <103229.rc520115782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103229#discussion_r520144640
X-GitHub-Login: zyansheep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/lunar-client/default.nix b/pkgs/games/lunar-client/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  appimageContents = appimageTools.extract {
> +    inherit name src;
> +  };
> +  src = fetchurl {
> +    url = "https://launcherupdates.lunarclientcdn.com/Lunar%20Client-${version}.AppImage";
> +    name = "lunar-client.AppImage";
> +    sha256 = "bb85a62127a9b3848cc60796c20ac75655794f1d3cd17cb6b5499bbf19d16019";
> +  };

I respect a person who likes their spacing : )
