From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:46:09 +0000
Message-ID: <108022.rc550420393@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550419040@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550419040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550420393
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/rkrlv2/default.nix b/pkgs/applications/audio/rkrlv2/default.nix
> @@ -1,26 +1,25 @@
> [...]
> -  repo = "rkrlv2";
> -  name = "${repo}-b2.0";
> +  pname = "rkrlv2";
> +  version = "beta_3";
>  
>    src = fetchFromGitHub {
>      owner = "ssj71";
> -    inherit repo;

Thanks.
