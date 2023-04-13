From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jazz2: init at 1.8.0
Date: Thu, 13 Apr 2023 12:35:42 +0000
Message-ID: <212426.rc1165458497@nixpkgs.nixlore.dev>
In-Reply-To: <212426.rc1165443901@nixpkgs.nixlore.dev>
References: <212426@nixpkgs.nixlore.dev> <212426.rc1165443901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212426#discussion_r1165458497
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/jazz2/content.nix b/pkgs/games/jazz2/content.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  inherit (jazz2) version src;
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    cp -r Content $out
> +  '';

I'm not really sure how I'm supposed to do that 😕

edit: i think i got this
