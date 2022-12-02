From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fox: 1.7.9 -> 1.7.81, unbreak on aarch64-darwin
Date: Fri, 02 Dec 2022 19:27:01 +0000
Message-ID: <204142.rc1038460733@nixpkgs.nixlore.dev>
In-Reply-To: <204142.patch.22f749ebacd6@nixpkgs.nixlore.dev>
References: <204142@nixpkgs.nixlore.dev> <204142.patch.22f749ebacd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204142#discussion_r1038460733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
> @@ -1,31 +1,32 @@
> [...]
>    pname = "fox";
> -  version = "1.7.9";
> +  version = "1.7.81";
>  
>    src = fetchurl {
> -    url = "ftp://ftp.fox-toolkit.org/pub/${pname}-${version}.tar.gz";
> -    sha256 = "1jb9368xsin3ppdf6979n5s7in3s9klbxqbwcp0z8misjixl7nzg";
> +    url = "http://fox-toolkit.org/ftp/${pname}-${version}.tar.gz";

no https in 2022...
