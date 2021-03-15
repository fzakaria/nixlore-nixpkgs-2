From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katago: 1.8.0 -> 1.8.1
Date: Mon, 15 Mar 2021 14:25:54 +0000
Message-ID: <116416.rc594381665@nixpkgs.nixlore.dev>
In-Reply-To: <116416.rc594380756@nixpkgs.nixlore.dev>
References: <116416@nixpkgs.nixlore.dev> <116416.rc594380756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116416#discussion_r594381665
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -34,14 +34,14 @@ let
>  
>  in env.mkDerivation rec {
>    pname = "katago";
> -  version = "1.8.0";
> +  version = "1.8.1";
>    githash = "8ffda1fe05c69c67342365013b11225d443445e8";

Unfortunately, it doesn't seem like this particular package can be automatically updated because of this. :(
