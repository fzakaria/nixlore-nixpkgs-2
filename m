From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra 6 : init at 6-0-598-0
Date: Fri, 14 Aug 2020 20:29:48 +0000
Message-ID: <95422.rc470851183@nixpkgs.nixlore.dev>
In-Reply-To: <95422@nixpkgs.nixlore.dev>
References: <95422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95422#discussion_r470851183
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra_6.nix b/pkgs/applications/science/math/geogebra/geogebra_6.nix
> @@ -0,0 +1,45 @@
> [...]
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [
> +    unzip
> +    makeWrapper
> +  ];
> +
> +  buildInputs = [];

Can be removed IMHO.
