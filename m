From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tfk8s: init at 0.1.0
Date: Fri, 12 Mar 2021 11:53:00 +0000
Message-ID: <115544.rc593117122@nixpkgs.nixlore.dev>
In-Reply-To: <115544.rc593106274@nixpkgs.nixlore.dev>
References: <115544@nixpkgs.nixlore.dev> <115544.rc593106274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115544#discussion_r593117122
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tfk8s/default.nix b/pkgs/tools/misc/tfk8s/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    owner = "jrhouston";
> +    repo = "tfk8s";
> +    rev = version;
> +    sha256 = "sha256-JzTWbkICOIfsHgMvpXz4bIWaXKKDAD8INSorMvnXiBw=";
> +  };
> +
> +  vendorSha256 = "sha256-r0c3y+nRc/hCTAT31DasQjxZN86BT8jnJmsLM7Ugrq4=";
> +  doCheck = false;

Fixed.
