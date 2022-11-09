From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvtop: 2.0.4 -> 3.0.1
Date: Wed, 09 Nov 2022 22:13:55 +0000
Message-ID: <199894.rc1018464378@nixpkgs.nixlore.dev>
In-Reply-To: <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
References: <199894@nixpkgs.nixlore.dev> <199894.patch.22a77842fcb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199894#discussion_r1018464378
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/default.nix b/pkgs/tools/system/nvtop/default.nix
> @@ -24,16 +24,23 @@ let
>    '';
>  in
>  stdenv.mkDerivation rec {
> -  pname = "nvtop" + pname-suffix;

pname-suffix is now unused.
