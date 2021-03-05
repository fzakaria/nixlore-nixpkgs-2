From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxflow: init at 3.0.5
Date: Fri, 05 Mar 2021 19:31:32 +0000
Message-ID: <115206.rc588619031@nixpkgs.nixlore.dev>
In-Reply-To: <115206.patch.cad7bb44f90d@nixpkgs.nixlore.dev>
References: <115206@nixpkgs.nixlore.dev> <115206.patch.cad7bb44f90d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115206#discussion_r588619031
X-GitHub-Login: jtojnar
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

Where did you get the license? Looks GPL3+ to me: https://github.com/gerddie/maxflow/search?q=license
