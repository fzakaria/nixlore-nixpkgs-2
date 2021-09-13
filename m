From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Mon, 13 Sep 2021 23:53:19 +0000
Message-ID: <127790.rc707796862@nixpkgs.nixlore.dev>
In-Reply-To: <127790.rc707346675@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev> <127790.rc707346675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#discussion_r707796862
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/generate-shell.nix b/pkgs/development/r-modules/generate-shell.nix
> @@ -5,13 +5,16 @@ stdenv.mkDerivation {
>  
>    buildCommand = "exit 1";
>  
> -  buildInputs = [ wget ];
> +  buildInputs = [ wget
> +                cacert
> +                nix];

Thank you for the feedback, fixed and pushed.
