From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scream: 3.4 -> 3.6
Date: Mon, 18 Jan 2021 13:31:40 +0000
Message-ID: <99414.rc559568453@nixpkgs.nixlore.dev>
In-Reply-To: <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
References: <99414@nixpkgs.nixlore.dev> <99414.patch.c219dfc43458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99414#discussion_r559568453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/scream/default.nix b/pkgs/applications/audio/scream/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Audio receiver for the Scream virtual network sound card";
> +    homepage = "https://github.com/duncanthrax/scream";
> +    license = licenses.mspl;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

Add yourself as a maintainer.
