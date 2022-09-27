From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnx: add Python support to runtime, package onnx-related Python packages
Date: Tue, 27 Sep 2022 14:17:24 +0000
Message-ID: <193188.rc981308534@nixpkgs.nixlore.dev>
In-Reply-To: <193188.patch.f1beeccc6a25@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev> <193188.patch.f1beeccc6a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188#discussion_r981308534
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -37,6 +40,8 @@ stdenv.mkDerivation rec {
>      fetchSubmodules = true;
>    };
>  
> +  # dontUnpack = true;

I think this was unintended
