From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.2.3 -> 1.2.6
Date: Mon, 30 Aug 2021 09:15:28 +0000
Message-ID: <135892.rc698326990@nixpkgs.nixlore.dev>
In-Reply-To: <135892.rc697878814@nixpkgs.nixlore.dev>
References: <135892@nixpkgs.nixlore.dev> <135892.rc697878814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135892#discussion_r698326990
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -45,25 +45,32 @@ python3Packages.buildPythonApplication rec {
> [...]
>      websockets
>    ];
>  
>    checkInputs = with python3Packages; [
>      pytestCheckHook
>    ];
>  
> +  doCheck = false;

done
