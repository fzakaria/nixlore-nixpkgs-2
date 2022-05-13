From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gfold: 3.0.0 -> 4.0.0
Date: Fri, 13 May 2022 21:46:09 +0000
Message-ID: <172368.rc872859318@nixpkgs.nixlore.dev>
In-Reply-To: <172368.patch.632019832919@nixpkgs.nixlore.dev>
References: <172368@nixpkgs.nixlore.dev> <172368.patch.632019832919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172368#discussion_r872859318
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
> @@ -1,28 +1,43 @@
> [...]
> +  passthru.tests.version = testVersion {
> +    package = gfold;
> +    command = "gfold --version";
> +    inherit version;
> +  };
>  
>    meta = with lib; {
>      inherit (src.meta) homepage;

the eval is failing due to this

please change it to a clickable url so we can click on it
