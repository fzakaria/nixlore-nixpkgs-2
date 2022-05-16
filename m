From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Mon, 16 May 2022 16:26:25 +0000
Message-ID: <172928.rc873930168@nixpkgs.nixlore.dev>
In-Reply-To: <172928.rc873911706@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev> <172928.rc873911706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#discussion_r873930168
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -34,6 +86,6 @@ in stdenv.mkDerivation rec {
>      maintainers = lib.teams.matrix.members;
>      license = lib.licenses.asl20;
>      platforms = lib.platforms.all;
> -    hydraPlatforms = [];
> +    hydraPlatforms = [ ];

https://github.com/NixOS/nixpkgs/pull/28585#discussion_r135388315
