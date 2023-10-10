From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Tue, 10 Oct 2023 08:09:17 +0000
Message-ID: <259068.rc1351796718@nixpkgs.nixlore.dev>
In-Reply-To: <259068.rc1350608581@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev> <259068.rc1350608581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#discussion_r1351796718
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/tensorrt/extension.nix b/pkgs/development/libraries/science/math/tensorrt/extension.nix
> @@ -38,13 +38,13 @@ final: prev: let
>      + ".tar.gz";
>  
>    tensorRTVersions = {
> -    "8.6.0" = [
> +    "8.6.1" = [

I agree that the current architecture lacks flexibility.
Maybe we can keep going with this change and leave the refactor for another PR. What do you think ?
