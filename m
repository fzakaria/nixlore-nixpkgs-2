From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidrome: 0.44.1 -> 0.45.1 and added aarch64 support
Date: Wed, 15 Sep 2021 13:45:56 +0000
Message-ID: <137703.rc709203498@nixpkgs.nixlore.dev>
In-Reply-To: <137703.patch.11e662a2feef@nixpkgs.nixlore.dev>
References: <137703@nixpkgs.nixlore.dev> <137703.patch.11e662a2feef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137703#discussion_r709203498
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,20 +1,26 @@
> [...]
> +    sha256 = "sha256-Va0DSmemj8hsaywoP6WKo/x+QQzSNwHCpU4VWs5lpbI=";
> +  });
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
>    unpackPhase = ''
> -     tar xvf $src navidrome
> +    tar xvf $src navidrome

Why not use unpackCmd?
