From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove metalab references
Date: Mon, 14 Mar 2022 00:05:20 +0000
Message-ID: <164046.rc825524505@nixpkgs.nixlore.dev>
In-Reply-To: <164046.patch.197cb04778e8@nixpkgs.nixlore.dev>
References: <164046@nixpkgs.nixlore.dev> <164046.patch.197cb04778e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164046#discussion_r825524505
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/forktty/default.nix b/pkgs/os-specific/linux/forktty/default.nix
> @@ -5,7 +5,7 @@ stdenv.mkDerivation rec {
>    version = "1.3";
>  
>    src = fetchurl {
> -    url = "http://sunsite.unc.edu/pub/linux/utils/terminal/forktty-${version}.tgz";
> +    url = "http://ibiblioPubLinux/utils/terminal/${pname}-${version}.tgz";

shouldn't this be `mirror://`
