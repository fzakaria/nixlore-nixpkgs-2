From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 15:20:19 +0000
Message-ID: <144253.rc747590235@nixpkgs.nixlore.dev>
In-Reply-To: <144253.patch.dd7f587346aa@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.patch.dd7f587346aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r747590235
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcint/default.nix b/pkgs/development/libraries/libcint/default.nix
> @@ -9,13 +9,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libcint";
> -  version = "4.4.0";
> +  version = "4.4.6";

not sure if it would break pyscf, but libcint v 5.0.0 is available. https://github.com/sunqm/libcint/releases/tag/v5.0.0
