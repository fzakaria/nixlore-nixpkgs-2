From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudatoolkit: reintroduce version 11.7.0 to master
Date: Mon, 08 Aug 2022 07:55:08 +0000
Message-ID: <185557.rc939936942@nixpkgs.nixlore.dev>
In-Reply-To: <185557.rc939719733@nixpkgs.nixlore.dev>
References: <185557@nixpkgs.nixlore.dev> <185557.rc939719733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185557#discussion_r939936942
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/extension.nix b/pkgs/test/cuda/cuda-samples/extension.nix
> @@ -11,6 +11,9 @@ final: prev: let
>      "11.4" = "082dkk5y34wyvjgj2p5j1d00rk8xaxb9z0mhvz16bd469r1bw2qk";
>      "11.5" = "sha256-AKRZbke0K59lakhTi8dX2cR2aBuWPZkiQxyKaZTvHrI=";
>      "11.6" = "sha256-AsLNmAplfuQbXg9zt09tXAuFJ524EtTYsQuUlV1tPkE=";
> +    # the tag 11.7 does not exists: see https://github.com/NVIDIA/cuda-samples/issues/128
> +    # maybe fixed by https://github.com/NVIDIA/cuda-samples/pull/133
> +    "11.7" = prev.lib.fakeSha256;

What do you suggest to handle the nonexistence of the tag?
