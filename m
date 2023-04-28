From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Fri, 28 Apr 2023 05:47:55 +0000
Message-ID: <227420.rc1179952903@nixpkgs.nixlore.dev>
In-Reply-To: <227420.rc1179499799@nixpkgs.nixlore.dev>
References: <227420@nixpkgs.nixlore.dev> <227420.rc1179499799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227420#discussion_r1179952903
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/bin.nix b/pkgs/development/python-modules/torchvision/bin.nix
> @@ -26,10 +28,17 @@ in buildPythonPackage {
>  
>    src = fetchurl srcs."${stdenv.system}-${pyVerNoDot}" or unsupported;
>  
> -  disabled = !(isPy37 || isPy38 || isPy39 || isPy310);
> +  disabled = !(isPy38 || isPy39 || isPy310 || isPy311);

Fixed :)
