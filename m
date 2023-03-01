From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.7.0 -> 0.8.1
Date: Wed, 01 Mar 2023 06:35:26 +0000
Message-ID: <217986.rc1121217902@nixpkgs.nixlore.dev>
In-Reply-To: <217986.rc1120631430@nixpkgs.nixlore.dev>
References: <217986@nixpkgs.nixlore.dev> <217986.rc1120631430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217986#discussion_r1121217902
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libjxl/default.nix b/pkgs/development/libraries/libjxl/default.nix
> @@ -21,28 +21,19 @@
> [...]
> +    sha256 = "sha256-WWuvUTMrlR6ePbEs01ulLnuMiUqGrh4qELWFh0QMaGU=";
>      # There are various submodules in `third_party/`.
>      fetchSubmodules = true;
>    };
>  
> -  patches = [
> -    # present in master
> -    (fetchpatch {

Fixed in [6e579a856509bb30af20e78bcf5a6fe0712729d](https://github.com/NixOS/nixpkgs/commit/66e579a856509bb30af20e78bcf5a6fe0712729d)
