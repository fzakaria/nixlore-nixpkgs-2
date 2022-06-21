From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geoserver: init at 2.21.0
Date: Tue, 21 Jun 2022 04:11:09 +0000
Message-ID: <178376.rc902144603@nixpkgs.nixlore.dev>
In-Reply-To: <178376.patch.c976deee0a00@nixpkgs.nixlore.dev>
References: <178376@nixpkgs.nixlore.dev> <178376.patch.c976deee0a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178376#discussion_r902144603
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/geoserver/default.nix b/pkgs/servers/geospatial/geoserver/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "sha256-UCr22Ffhnux6eA0w5qoaf5Hvuypsl/FGpK+emi8G0Mc=";
> +  };
> +
> +  sourceRoot = ".";
> +  nativeBuildInputs = [ unzip makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/geoserver

Please run the pre and postInstall phases
