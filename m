From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xgboost: CMakeLists.txt does not respect CUDA_HOST_COMPILER
Date: Tue, 21 Feb 2023 23:35:53 +0000
Message-ID: <217333.rc1113677130@nixpkgs.nixlore.dev>
In-Reply-To: <217333.patch.85323f302e47@nixpkgs.nixlore.dev>
References: <217333@nixpkgs.nixlore.dev> <217333.patch.85323f302e47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217333#discussion_r1113677130
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
> @@ -76,7 +92,8 @@ stdenv.mkDerivation rec {
>  
>    installPhase =
>      let libname = "libxgboost${stdenv.hostPlatform.extensions.sharedLibrary}";
> -    in ''
> +    in

let's just leave this as it was so as not to pollute the git blame history
