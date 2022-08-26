From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Fri, 26 Aug 2022 20:44:25 +0000
Message-ID: <183108.rc956435489@nixpkgs.nixlore.dev>
In-Reply-To: <183108.rc955356067@nixpkgs.nixlore.dev>
References: <183108@nixpkgs.nixlore.dev> <183108.rc955356067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183108#discussion_r956435489
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    name = "FiraMath-Regluar.otf";
> +  };
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    install -D $src -t $out/share/fonts/opentype/
> +  '';

Looks correct to me. What is the error exactly?
