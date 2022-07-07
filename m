From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Thu, 07 Jul 2022 20:43:47 +0000
Message-ID: <178289.rc916266267@nixpkgs.nixlore.dev>
In-Reply-To: <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r916266267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -179,4 +88,13 @@ stdenv.mkDerivation rec {
> [...]
> +    description = "Office suite, formerly Kingsoft Office";
> +    homepage = "https://www.wps.com";
> +    platforms = [ "x86_64-linux" ];
> +    hydraPlatforms = [ ];
> +    license = licenses.unfreeRedistributable;
> +    maintainers = with maintainers; [ mlatus th0rgal ];
> +  };
> +}

files in git should have a final new line
