From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] omorfi: init at 0.9.9
Date: Sat, 08 Jul 2023 13:52:00 +0000
Message-ID: <238378.rc1257272747@nixpkgs.nixlore.dev>
In-Reply-To: <238378.rc1254896398@nixpkgs.nixlore.dev>
References: <238378@nixpkgs.nixlore.dev> <238378.rc1254896398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238378#discussion_r1257272747
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvoikko/default.nix b/pkgs/development/libraries/libvoikko/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "voikko";
> +    repo = "corevoikko";
> +    rev = "refs/tags/rel-libvoikko-${version}";
> +    hash = "sha256-0MIQ54dCxyAfdgYWmmTVF+Yfa15K2sjJyP1JNxwHP2M=";
> +  };
> +
> +  configureFlags = [ "--disable-hfst" ];

Looks like it was just a leftover before I packaged hfst-ospell, I removed it now
