From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilemaker: init at 2.2.0
Date: Thu, 19 May 2022 13:02:46 +0000
Message-ID: <171829.rc877027785@nixpkgs.nixlore.dev>
In-Reply-To: <171829.patch.a4ebcee81e19@nixpkgs.nixlore.dev>
References: <171829@nixpkgs.nixlore.dev> <171829.patch.a4ebcee81e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171829#discussion_r877027785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tilemaker/default.nix b/pkgs/applications/misc/tilemaker/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    installManPage $src/docs/man/tilemaker.1
> +    install -Dm644 $src/resources/* -t $out/share/tilemaker
> +  '';
> +
> +  meta = with lib; {
> +    description = "Make OpenStreetMap vector tiles without the stack";
> +    homepage = "https://tilemaker.org/";
> +    license = licenses.free; # FTWPL

Please add this to `lib.licenses.nix`.
