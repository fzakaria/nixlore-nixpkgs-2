From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_2: 2.7.0 -> 2.7.1
Date: Thu, 03 Sep 2020 07:41:50 +0000
Message-ID: <96995.rc482772698@nixpkgs.nixlore.dev>
In-Reply-To: <96995.patch.e26842108d16@nixpkgs.nixlore.dev>
References: <96995@nixpkgs.nixlore.dev> <96995.patch.e26842108d16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96995#discussion_r482772698
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/dune/2.nix b/pkgs/development/tools/ocaml/dune/2.nix
> @@ -1,22 +1,30 @@
> [...]
> +    sha256 = "0lnfmc06yhbdiv6mmp0aksnnvzz4aw4zabrdg89p5msyzir3qrvn";
>    };
>  
>    buildInputs = [ ocaml findlib ];
>  
>    buildFlags = "release";
>  
> +  patches = [

This attribute should be inherited in dune-build-info…
