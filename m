From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crun: 1.4.1 -> 1.4.2
Date: Wed, 26 Jan 2022 16:08:17 +0000
Message-ID: <156871.rc792798991@nixpkgs.nixlore.dev>
In-Reply-To: <156871.patch.b20b01964bf8@nixpkgs.nixlore.dev>
References: <156871@nixpkgs.nixlore.dev> <156871.patch.b20b01964bf8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156871#discussion_r792798991
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/crun/default.nix b/pkgs/applications/virtualization/crun/default.nix
> @@ -37,13 +37,13 @@ let
> [...]
> +  version = "1.4.2";
>  
>    src = fetchFromGitHub {
>      owner = "containers";
>      repo = pname;
>      rev = version;
> -    sha256 = "sha256-j2+ga+jnKnjnFGmrOOym99keLALg7wR7Jk+jjesiMc4=";
> +    sha256 = "sha256:0lixhh2fbj2246vgbz6bp36a9im16ihfknf9hz9vb9d0q0xlfsyc";

Can we stick to the SRI SHA's? :)
