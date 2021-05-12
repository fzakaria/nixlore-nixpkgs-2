From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Adoption of some packages from worldofpeace
Date: Wed, 12 May 2021 16:52:50 +0000
Message-ID: <122712.rc631224777@nixpkgs.nixlore.dev>
In-Reply-To: <122712.patch.9cb3114a547a@nixpkgs.nixlore.dev>
References: <122712@nixpkgs.nixlore.dev> <122712.patch.9cb3114a547a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122712#discussion_r631224777
X-GitHub-Login: SuperSandro2000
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

Can we just use nix-update instead?
