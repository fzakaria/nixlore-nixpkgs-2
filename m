From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wavpack: 5.3.0 -> 5.4.0
Date: Wed, 13 Jan 2021 23:00:12 +0000
Message-ID: <109323.rc556934219@nixpkgs.nixlore.dev>
In-Reply-To: <109323.patch.09e2b9aa8220@nixpkgs.nixlore.dev>
References: <109323@nixpkgs.nixlore.dev> <109323.patch.09e2b9aa8220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109323#discussion_r556934219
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

Could we switch to `fetchFromGitHub` instead? Asking this because this would make it easier to bump using automated tools like `nix-update` for example.
