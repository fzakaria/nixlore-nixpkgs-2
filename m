From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 16:38:51 +0000
Message-ID: <201562.rc1028279931@nixpkgs.nixlore.dev>
In-Reply-To: <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.patch.a0393ca30c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028279931
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/osquery/default.nix b/pkgs/tools/system/osquery/default.nix
> @@ -0,0 +1,79 @@
> +{ pkgs }:
> +
> +with pkgs;
> +let
> +  buildStdenv = overrideCC stdenv llvmPackages.clangUseLLVM;
> +  opensslArchive =
> +    let
> +      # https://github.com/osquery/osquery/blob/master/libraries/cmake/formula/openssl/CMakeLists.txt#L3-L4

Can you make this a permalink? (And throughout)

https://github.com/osquery/osquery/blob/d8330d915869281a366eb8f48c42a3a7a14e418f/libraries/cmake/formula/openssl/CMakeLists.txt#L3-L4
