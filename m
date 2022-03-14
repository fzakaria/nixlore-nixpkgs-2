From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Remove metalab references
Date: Mon, 14 Mar 2022 00:19:22 +0000
Message-ID: <164046.rc825526326@nixpkgs.nixlore.dev>
In-Reply-To: <164046.rc825524505@nixpkgs.nixlore.dev>
References: <164046@nixpkgs.nixlore.dev> <164046.rc825524505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164046#discussion_r825526326
X-GitHub-Login: AndersonTorres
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

oh man
