From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygltf: inline in draco
Date: Mon, 26 Jun 2023 00:46:35 +0000
Message-ID: <239641.rc1241351062@nixpkgs.nixlore.dev>
In-Reply-To: <239641.rc1241186838@nixpkgs.nixlore.dev>
References: <239641@nixpkgs.nixlore.dev> <239641.rc1241186838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239641#discussion_r1241351062
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13201,7 +13201,10 @@ with pkgs;
>  
>    tinyfecvpn = callPackage ../tools/networking/tinyfecvpn { };
>  
> -  tinygltf = callPackage ../development/libraries/tinygltf { };
> +  tinygltf = throw ''

Nothing, it is just there because someone forgot to hit the button.
