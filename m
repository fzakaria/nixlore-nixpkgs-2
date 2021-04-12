From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lady-heather: init at 5.0
Date: Mon, 12 Apr 2021 02:03:18 +0000
Message-ID: <119199.rc611286597@nixpkgs.nixlore.dev>
In-Reply-To: <119199.patch.8ebc0a9f396e@nixpkgs.nixlore.dev>
References: <119199@nixpkgs.nixlore.dev> <119199.patch.8ebc0a9f396e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119199#discussion_r611286597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/lady-heather/default.nix b/pkgs/applications/science/electronics/lady-heather/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp heather $out/bin
> +    cp heather.xpm $out/bin
> +    cp heather.xbm $out/bin
> +    cp *.wav $out/bin
> +    cp heather.cal $out/bin

Are those executables? They most likely go into share or etc.
