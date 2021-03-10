From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmedcon: init at 0.21.0
Date: Wed, 10 Mar 2021 19:47:25 +0000
Message-ID: <115820.rc591822848@nixpkgs.nixlore.dev>
In-Reply-To: <115820.rc591809608@nixpkgs.nixlore.dev>
References: <115820@nixpkgs.nixlore.dev> <115820.rc591809608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115820#discussion_r591822848
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  version = "0.21.0";
> +
> +  src = fetchurl {
> +    url = "https://prdownloads.sourceforge.net/${pname}/${pname}-${version}.tar.bz2";
> +    sha256 = "0yfnbrcil5i76z1wbg308pb1mnjbcxy6nih46qpqs038v1lhh4q8";
> +  };
> +
> +  outputs = [ "out" ];

done.
