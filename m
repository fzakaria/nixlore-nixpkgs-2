From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adoption of some packages from worldofpeace
Date: Mon, 17 May 2021 22:59:44 +0000
Message-ID: <122712.rc633919206@nixpkgs.nixlore.dev>
In-Reply-To: <122712.rc631224777@nixpkgs.nixlore.dev>
References: <122712@nixpkgs.nixlore.dev> <122712.rc631224777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122712#discussion_r633919206
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/celluloid/default.nix b/pkgs/applications/video/celluloid/default.nix
> @@ -50,22 +50,20 @@ stdenv.mkDerivation rec {
> [...]
> -    maintainers = with maintainers; [ ];
> +    maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.linux;
>    };
> +
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };

In other words, get rid of these lines? Looks fine to me.
