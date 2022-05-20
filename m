From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.deal: init at 4.23.3
Date: Fri, 20 May 2022 10:36:34 +0000
Message-ID: <173141.rc878001922@nixpkgs.nixlore.dev>
In-Reply-To: <173141.rc874009169@nixpkgs.nixlore.dev>
References: <173141@nixpkgs.nixlore.dev> <173141.rc874009169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173141#discussion_r878001922
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vaa/default.nix b/pkgs/development/python-modules/vaa/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    owner = "life4";
> +    repo = pname;
> +    rev = "refs/tags/v.${version}";
> +    hash = "sha256-24GTTJSZ55ejyHoWP1/S3DLTKvOolAJr9UhWoOm84CU=";
> +  };
> +
> +  nativeBuildInputs = [
> +    flit

done :+1: 
Side question: Why prefer `flit_core` over `flit`?
