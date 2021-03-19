From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polar-bookshelf: init at 1.100.14
Date: Fri, 19 Mar 2021 09:12:57 +0000
Message-ID: <116822.rc597514923@nixpkgs.nixlore.dev>
In-Reply-To: <116822.patch.91913d3660b9@nixpkgs.nixlore.dev>
References: <116822@nixpkgs.nixlore.dev> <116822.patch.91913d3660b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116822#discussion_r597514923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/polar-bookshelf/1.100.14.nix b/pkgs/applications/misc/polar-bookshelf/1.100.14.nix
> @@ -0,0 +1,90 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://getpolarized.io/";
> +    description = "Personal knowledge repository for PDF and web content supporting incremental reading and document annotation";
> +    license = licenses.gpl3Only;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.noneucat ];

Please don't add other people as maintainer.
