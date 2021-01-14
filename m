From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: 5.3.0 -> 5.4.0
Date: Thu, 14 Jan 2021 16:12:26 +0000
Message-ID: <109323.rc557513087@nixpkgs.nixlore.dev>
In-Reply-To: <109323.rc556934219@nixpkgs.nixlore.dev>
References: <109323@nixpkgs.nixlore.dev> <109323.rc556934219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109323#discussion_r557513087
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wavpack/default.nix b/pkgs/development/libraries/wavpack/default.nix
> @@ -1,21 +1,22 @@
> [...]
>    buildInputs = stdenv.lib.optional stdenv.isDarwin libiconv;
>  
>    src = fetchurl {
> -    url = "http://www.wavpack.com/${pname}-${version}.tar.bz2";
> -    sha256 = "00baiag7rlkzc6545dqdp4p5sr7xc3n97n7qdkgx58c544x0pw5n";
> +    url = "https://www.wavpack.com/${pname}-${version}.tar.bz2";
> +    sha256 = "0d60r8bfvnm6j8ckajjfrcvrix5ac6yvn28vbq062bd7z7fac5h7";
>    };

Strange, it should. But oh well, it is fine the way it is too.
