From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Fri, 06 Oct 2023 07:36:01 +0000
Message-ID: <259068.rc1348354316@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1347721588@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1347721588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1348354316
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -13872,6 +13872,7 @@ self: super: with self; {
>        if pkgs.config.cudaSupport
>        then pkgs.magma-cuda-static
>        else pkgs.magma;
> +    cudaPackages = pkgs.cudaPackages_12;

No I thought it was needing it but it works fine with cuda 11 as well. I reverted that change.
