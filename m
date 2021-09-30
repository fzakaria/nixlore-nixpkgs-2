From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocl-icd: 2.2.10 -> 2.3.1
Date: Thu, 30 Sep 2021 21:56:07 +0000
Message-ID: <139969.rc719794832@nixpkgs.nixlore.dev>
In-Reply-To: <139969.patch.0c0bb2d6e37e@nixpkgs.nixlore.dev>
References: <139969@nixpkgs.nixlore.dev> <139969.patch.0c0bb2d6e37e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139969#discussion_r719794832
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ocl-icd/default.nix b/pkgs/development/libraries/ocl-icd/default.nix
> @@ -1,15 +1,25 @@
> [...]
> +, addOpenGLRunpath
> +, autoreconfHook
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "ocl-icd";
> -  version = "2.2.10";
> +  version = "2.2.13";

2.3.1 is out, any reason to not use the latest version?
