From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Thu, 30 Nov 2023 07:19:13 +0000
Message-ID: <259068.rc1410248441@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1410045569@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1410045569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1410248441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/default.nix b/pkgs/development/python-modules/torch/default.nix
> @@ -160,6 +165,7 @@ in buildPythonPackage rec {
>    ];
>  
>    postPatch = lib.optionalString rocmSupport ''
> +    rm cmake/Modules/FindCUDAToolkit.cmake

Oh right !
Done
