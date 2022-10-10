From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factplusplus: init at 1.6.5
Date: Mon, 10 Oct 2022 08:52:38 +0000
Message-ID: <194714.rc991048969@nixpkgs.nixlore.dev>
In-Reply-To: <194714@nixpkgs.nixlore.dev>
References: <194714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194714#discussion_r991048969
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/factplusplus/default.nix b/pkgs/applications/science/logic/factplusplus/default.nix
> @@ -0,0 +1,39 @@
> +{ stdenv, lib, fetchFromBitbucket, cmake, jdk }:
> +
> +stdenv.mkDerivation rec {
> +
> +  pname = "factplusplus";
> +  version = "1.6.5";
> +  name = "${pname}-${version}";

This line is unnecessary.
