From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kak-lsp: 8.0.0 -> 9.0.0
Date: Sun, 14 Feb 2021 05:01:53 +0000
Message-ID: <110663.rc575754144@nixpkgs.nixlore.dev>
In-Reply-To: <110663.rc564885843@nixpkgs.nixlore.dev>
References: <110663@nixpkgs.nixlore.dev> <110663.rc564885843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110663#discussion_r575754144
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kak-lsp/default.nix b/pkgs/tools/misc/kak-lsp/default.nix
> @@ -2,16 +2,16 @@
> [...]
> -    sha256 = "0nka51szivwhlfkimjiyzj67nxh75m784c28ass6ihlfax631w9m";
> +    sha256 = "1wfv2fy5ga6kc51zka3pak0hq97csm2l11bz74w3n1hrf5q9nnf8";
>    };
>  
> -  cargoSha256 = "174qy50m9487vv151vm8q6sby79dq3gbqjbz6h4326jwsc9wwi8c";
> +  cargoSha256 = "0g67s6n45rxvv1q5s7x5ajh5n16p68bhlsrsjp46qamrraz63d68";
>  
>    buildInputs = lib.optional stdenv.isDarwin [ darwin.apple_sdk.frameworks.Security ];

Updated in 35a2887. I'm only able to test this on NixOS, but let me know if this is not how you expected it.
