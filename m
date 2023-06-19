From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Mon, 19 Jun 2023 03:23:47 +0000
Message-ID: <224927.rc1233482840@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#discussion_r1233482840
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11664,6 +11670,7 @@ self: super: with self; {
>  
>    tensorflow-bin = callPackage ../development/python-modules/tensorflow/bin.nix {
>      cudaSupport = pkgs.config.cudaSupport or false;
> +    cudaPackages = pkgs.cudaPackages_11_7;

Any particular reason this is being held back to 11.7?
