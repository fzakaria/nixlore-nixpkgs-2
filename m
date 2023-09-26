From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Tue, 26 Sep 2023 04:51:07 +0000
Message-ID: <255998.rc1336621450@nixpkgs.nixlore.dev>
In-Reply-To: <255998.rc1336447409@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.rc1336447409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1336621450
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -90,6 +90,11 @@ let
>      # unfortunately the shared libraries have yet to been patched by nix, thus tests will fail
>      doCheck = false;
>  
> +    postInstall = ''
> +      # pybind11_protobuf needs access to python/google/protobuf/proto_api.h

Ok.
