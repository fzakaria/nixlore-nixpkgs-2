From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Thu, 16 Sep 2021 20:58:23 +0000
Message-ID: <134913.rc710477357@nixpkgs.nixlore.dev>
In-Reply-To: <134913.rc710438117@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev> <134913.rc710438117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#discussion_r710477357
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glm/default.nix b/pkgs/development/libraries/glm/default.nix
> @@ -41,10 +57,10 @@ stdenv.mkDerivation rec {
> [...]
>        specification and released under the MIT license.
>      '';
> -    homepage = "http://glm.g-truc.net/";
> +    homepage = "https://github.com/g-truc/glm";
>      license = licenses.mit;
>      platforms = platforms.unix;
> -    maintainers = with lib.maintainers; [ ];
> +    maintainers = with lib.maintainers; [ smancill ];

Fixed.
