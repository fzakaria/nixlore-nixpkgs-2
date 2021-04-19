From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Mon, 19 Apr 2021 03:11:49 +0000
Message-ID: <119719.rc615517754@nixpkgs.nixlore.dev>
In-Reply-To: <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.patch.22ecb14d70e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r615517754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seahub/default.nix b/pkgs/development/python-modules/seahub/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    owner = "haiwen";
> +    repo = "seahub";
> +    rev = "v${version}-server";
> +    sha256 = "0wi1m6k1km2n17s19jxg05jhmv7x59w92mijnay786ghhakd9y1r";
> +  };
> +
> +  dontBuild = true;
> +  doCheck = false;

Why did you disable tests? Please add a comment with that information.
