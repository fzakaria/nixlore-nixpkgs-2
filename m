From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Sun, 10 Jan 2021 11:16:22 +0000
Message-ID: <108923.rc554551813@nixpkgs.nixlore.dev>
In-Reply-To: <108923.rc554540039@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev> <108923.rc554540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#discussion_r554551813
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7386,9 +7392,7 @@ in {
>      cudatoolkit = pkgs.cudatoolkit_11_0;
>      cudnn = pkgs.cudnn_cudatoolkit_11_0;
>      nccl = pkgs.nccl_cudatoolkit_11;
> -    openssl = pkgs.openssl_1_1;
>      inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
> -    inherit (pkgs) flatbuffers;

Changed the names to avoid the conflict, see above.
