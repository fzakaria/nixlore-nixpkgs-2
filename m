From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxflow: init at 3.0.5
Date: Fri, 05 Mar 2021 20:03:17 +0000
Message-ID: <115206.rc588648691@nixpkgs.nixlore.dev>
In-Reply-To: <115206.rc588619031@nixpkgs.nixlore.dev>
References: <115206@nixpkgs.nixlore.dev> <115206.rc588619031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115206#discussion_r588648691
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/maxflow/default.nix b/pkgs/development/libraries/maxflow/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  meta = with lib; {
> +    description = "Software for computing mincut/maxflow in a graph";
> +    homepage = "https://github.com/gerddie/maxflow";
> +    license = with licenses; [ gpl2Only gpl3Only ];

My bad, I'll change this. I was going off of the license description in the README.
