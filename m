From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debian-goodies: init at 0.87
Date: Wed, 20 Apr 2022 18:07:44 +0000
Message-ID: <169117.rc854418172@nixpkgs.nixlore.dev>
In-Reply-To: <169117.rc852478478@nixpkgs.nixlore.dev>
References: <169117@nixpkgs.nixlore.dev> <169117.rc852478478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169117#discussion_r854418172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/debian-goodies/default.nix b/pkgs/applications/misc/debian-goodies/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Small toolbox-style utilities for Debian systems";
> +    homepage = "https://salsa.debian.org/debian/debian-goodies";
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ SuperSandro2000 ];
> +  };

probably all, just some shell scripts.
