From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnetCorePackages.*_5*: 5.0.0 -> 5.0.10
Date: Mon, 20 Sep 2021 12:28:50 +0000
Message-ID: <138296.rc712119607@nixpkgs.nixlore.dev>
In-Reply-To: <138296.rc712110582@nixpkgs.nixlore.dev>
References: <138296@nixpkgs.nixlore.dev> <138296.rc712110582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138296#discussion_r712119607
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/wasabibackend/create_deps.sh b/pkgs/applications/blockchains/wasabibackend/create_deps.sh
> @@ -30,69 +43,56 @@ DEPS_TEMPLATE="
> [...]
> +for package in *
> +do
> +    cd "$package"
> +    for version in *
> +    do
> +        found=false
> +        for repo in "${repos[@]}"
> +        do

Yeah, I prefer that too; just copied that from somewhere else... Hope to fix all these things and use nuget-to-nix instead of all the different things done in those scripts.
