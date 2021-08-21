From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeroc-ice-36: 3.6.3 -> 3.6.5, fix; zeroc-ice: 3.7.2 -> 3.7.6, enable tests; both: clarify license
Date: Sat, 21 Aug 2021 16:22:22 +0000
Message-ID: <135087.rc693373579@nixpkgs.nixlore.dev>
In-Reply-To: <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
References: <135087@nixpkgs.nixlore.dev> <135087.patch.679c67ced8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135087#discussion_r693373579
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zeroc-ice/3.6.nix b/pkgs/development/libraries/zeroc-ice/3.6.nix
> @@ -53,10 +54,5 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  meta = with lib; {
> -    homepage = "http://www.zeroc.com/ice.html";
> -    description = "The internet communications engine";
> -    license = licenses.gpl2;
> -    platforms = platforms.unix;
> -  };

also, this one had no maintainer.
