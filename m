From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dataexplorer: init at 3.6.2
Date: Wed, 31 Aug 2022 23:18:12 +0000
Message-ID: <187023.rc960096935@nixpkgs.nixlore.dev>
In-Reply-To: <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
References: <187023@nixpkgs.nixlore.dev> <187023.patch.16013ac6c483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187023#discussion_r960096935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/dataexplorer/default.nix b/pkgs/applications/science/electronics/dataexplorer/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  version = "3.6.2";
> +
> +  src = fetchurl {
> +    url = "mirror://savannah/dataexplorer/dataexplorer-${version}-src.tar.gz";
> +    sha256 = "sha256-2e8qeoJh7z/RIowMtAd8PGcMPck5H8iHqel6bW7EQ0E=";
> +  };
> +
> +  nativeBuildInputs = [ jdk ant makeWrapper ];

Shouldn't jdk go to buildInputs?
