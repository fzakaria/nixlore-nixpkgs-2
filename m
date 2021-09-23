From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Thu, 23 Sep 2021 14:38:39 +0000
Message-ID: <137669.rc714865382@nixpkgs.nixlore.dev>
In-Reply-To: <137669.rc714863349@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev> <137669.rc714863349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#discussion_r714865382
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plasma-wayland-protocols/default.nix b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
> @@ -5,11 +5,11 @@
>  
>  mkDerivation rec {
>    pname = "plasma-wayland-protocols";
> -  version = "1.3.0";
> +  version = "1.4.0";

I'm not sure, maybe this library is not considered part of the official kde-frameworks distribution/release, and/or has different release schedule.
