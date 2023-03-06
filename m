From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokefinder: Add `qtwayland`
Date: Mon, 06 Mar 2023 16:13:33 +0000
Message-ID: <219839.rc1126688656@nixpkgs.nixlore.dev>
In-Reply-To: <219839.rc1126543828@nixpkgs.nixlore.dev>
References: <219839@nixpkgs.nixlore.dev> <219839.rc1126543828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219839#discussion_r1126688656
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/pokefinder/default.nix b/pkgs/tools/games/pokefinder/default.nix
> @@ -35,7 +36,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake wrapQtAppsHook ];
>  
> -  buildInputs = [ qtbase qttools ];
> +  buildInputs = [ qtbase qttools qtwayland ];

Good idea, thanks.
