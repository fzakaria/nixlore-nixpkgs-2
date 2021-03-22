From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.36.1 -> 1.36.4
Date: Mon, 22 Mar 2021 00:45:34 +0000
Message-ID: <117155.rc598367354@nixpkgs.nixlore.dev>
In-Reply-To: <117155.patch.05212df6b40c@nixpkgs.nixlore.dev>
References: <117155@nixpkgs.nixlore.dev> <117155.patch.05212df6b40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117155#discussion_r598367354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/grpc/default.nix b/pkgs/development/libraries/grpc/default.nix
> @@ -3,13 +3,13 @@
>  }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.36.1"; # N.B: if you change this, change pythonPackages.grpcio-tools to a matching version too
> +  version = "1.36.4"; # N.B: if you change this, change pythonPackages.grpcio-tools to a matching version too

Did you check pythonPackages.grpcio-tools?
