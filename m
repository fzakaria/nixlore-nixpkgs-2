From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.azure-*: update
Date: Sat, 04 Feb 2023 22:19:43 +0000
Message-ID: <211553.rc1096592972@nixpkgs.nixlore.dev>
In-Reply-To: <211553.rc1096588865@nixpkgs.nixlore.dev>
References: <211553@nixpkgs.nixlore.dev> <211553.rc1096588865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211553#discussion_r1096592972
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-cosmos/default.nix b/pkgs/development/python-modules/azure-cosmos/default.nix
> @@ -6,12 +6,12 @@
> [...]
> -  version = "3.2.0";
> +  version = "4.3.0";
>    pname = "azure-cosmos";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "4f77cc558fecffac04377ba758ac4e23f076dc1c54e2cf2515f85bc15cbde5c6";
> +    sha256 = "";

nix-update messed it up, it occasionally leaves these empty hashes. Let me fix it.
