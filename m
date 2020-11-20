From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unit: 1.20.0 -> 1.21.0
Date: Fri, 20 Nov 2020 16:28:48 +0000
Message-ID: <104363.rc527808303@nixpkgs.nixlore.dev>
In-Reply-To: <104363.rc527714744@nixpkgs.nixlore.dev>
References: <104363@nixpkgs.nixlore.dev> <104363.rc527714744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104363#discussion_r527808303
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -30,19 +31,19 @@ let
> [...]
>  in stdenv.mkDerivation rec {
> -  version = "1.20.0";
> +  version = "1.21.0";
>    pname = "unit";
>  
>    src = fetchFromGitHub {
>      owner = "nginx";
>      repo = "unit";

Thanks, fixed.
