From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_martin:_0.5.0_=E2=86=92_0.6.1?=
Date: Tue, 22 Nov 2022 09:41:44 +0000
Message-ID: <202221.rc1029094797@nixpkgs.nixlore.dev>
In-Reply-To: <202221.patch.6b3271ebeed4@nixpkgs.nixlore.dev>
References: <202221@nixpkgs.nixlore.dev> <202221.patch.6b3271ebeed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202221#discussion_r1029094797
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/geospatial/martin/default.nix b/pkgs/servers/geospatial/martin/default.nix
> @@ -2,31 +2,26 @@
> [...]
>  
>    doCheck = false;
>  
>    meta = with lib; {
>      description = "Blazing fast and lightweight PostGIS vector tiles server";
> -    homepage = "https://martin.urbica.co/";
> +    homepage = "https://martin.maplibre.org/";
>      license = licenses.mit;

The new license is "MIT OR Apache-2.0": https://github.com/maplibre/martin/pull/364/files

I'm unsure if/how to express this.
