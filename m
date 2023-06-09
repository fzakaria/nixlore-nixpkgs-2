From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iodine: unstable-2019-09-27 -> 0.8.0
Date: Fri, 09 Jun 2023 19:32:48 +0000
Message-ID: <227781.rc1224688927@nixpkgs.nixlore.dev>
In-Reply-To: <227781.patch.40b7b915a7bb@nixpkgs.nixlore.dev>
References: <227781@nixpkgs.nixlore.dev> <227781.patch.40b7b915a7bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227781#discussion_r1224688927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iodine/default.nix b/pkgs/tools/networking/iodine/default.nix
> @@ -2,20 +2,20 @@
> [...]
> +  version = "v0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "yarrick";
>      repo = "iodine";
> -    rev = "8e14f18";
> -    sha256 = "0k8m99qfjd5n6n56jnq85y7q8h2i2b8yw6ba0kxsz4jyx97lavg3";
> +    rev = "607b9d3";

We must use a long hash to prevent 404 when more commits are added by eg forks.
