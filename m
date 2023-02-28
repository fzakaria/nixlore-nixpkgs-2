From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjxl: 0.7.0 -> 0.8.1
Date: Tue, 28 Feb 2023 19:00:50 +0000
Message-ID: <217986.rc1120631430@nixpkgs.nixlore.dev>
In-Reply-To: <217986.patch.66e579a85650@nixpkgs.nixlore.dev>
References: <217986@nixpkgs.nixlore.dev> <217986.patch.66e579a85650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217986#discussion_r1120631430
X-GitHub-Login: ajs124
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

if you want to, you can remove `fetchpatch` from line 2, because it's now unused.
