From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyscf: 1.7.6.post1 -> 2.0.1
Date: Thu, 11 Nov 2021 21:24:24 +0000
Message-ID: <144253.rc747825969@nixpkgs.nixlore.dev>
In-Reply-To: <144253.rc747590235@nixpkgs.nixlore.dev>
References: <144253@nixpkgs.nixlore.dev> <144253.rc747590235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144253#discussion_r747825969
X-GitHub-Login: sheepforce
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

Upstream builds this release against 4.4.6 at least, as far as I can see. I would leave it for now as is to not make it even more difficult and maybe make another PR later. :slightly_smiling_face:
