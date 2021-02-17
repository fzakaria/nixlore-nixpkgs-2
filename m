From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postrunner: init at 1.0.5
Date: Wed, 17 Feb 2021 01:01:15 +0000
Message-ID: <113317.rc577248242@nixpkgs.nixlore.dev>
In-Reply-To: <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
References: <113317@nixpkgs.nixlore.dev> <113317.patch.484cf053176d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113317#discussion_r577248242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/postrunner/default.nix b/pkgs/applications/misc/postrunner/default.nix
> @@ -0,0 +1,16 @@
> [...]
> +  gemdir = ./.;
> +  exes = [ "postrunner" ];
> +
> +  meta = with lib; {
> +    description = "PostRunner is an application to manage FIT files produced by Garmin products";
> +    homepage    = "https://github.com/scrapper/postrunner.git";
> +    version = (import ./gemset.nix).postrunner.version;
> +    license     = licenses.gpl2;

gpl2Plus or gpl2Only?
