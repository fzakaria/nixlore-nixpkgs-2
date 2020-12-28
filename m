From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.17.1 -> 3.2.35.1
Date: Mon, 28 Dec 2020 16:07:28 +0000
Message-ID: <107749.rc549400478@nixpkgs.nixlore.dev>
In-Reply-To: <107749.rc549385730@nixpkgs.nixlore.dev>
References: <107749@nixpkgs.nixlore.dev> <107749.rc549385730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107749#discussion_r549400478
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/calamares/default.nix b/pkgs/tools/misc/calamares/default.nix
> @@ -6,16 +6,17 @@
> [...]
>    # release including submodule
>    src = fetchurl {
>      url = "https://github.com/${pname}/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";
> -    sha256 = "156zpjyw8w4y23aa60mvg3d3mr0kzfq5jkl7ixgahq33zpc17ms8";
> +    sha256 = "s2wnwcdrcJLG5NhugSkntBCYfPuv3T/9+PclbmK0BJ4=";
>    };
>  
> +  nativeBuildInputs = [ cmake cmake-extra-modules ];

oops
