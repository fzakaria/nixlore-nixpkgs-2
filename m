From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: init at 1.12.1 (resurrected)
Date: Sun, 14 Aug 2022 16:26:43 +0000
Message-ID: <186643.rc945313133@nixpkgs.nixlore.dev>
In-Reply-To: <186643.rc945299138@nixpkgs.nixlore.dev>
References: <186643@nixpkgs.nixlore.dev> <186643.rc945299138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186643#discussion_r945313133
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oneDNN/default.nix b/pkgs/development/libraries/oneDNN/default.nix
> @@ -5,13 +5,13 @@
>  # https://github.com/oneapi-src/oneDNN#oneapi-deep-neural-network-library-onednn
>  stdenv.mkDerivation rec {
>    pname = "oneDNN";
> -  version = "2.3.2";
> +  version = "2.6.1";

created a seperate commit
