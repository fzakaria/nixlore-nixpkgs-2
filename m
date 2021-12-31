From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] realesrgan-ncnn-vulkan: init at 0.1.3.2
Date: Fri, 31 Dec 2021 13:41:53 +0000
Message-ID: <152474.rc777007203@nixpkgs.nixlore.dev>
In-Reply-To: <152474.patch.7d8a22436c3a@nixpkgs.nixlore.dev>
References: <152474@nixpkgs.nixlore.dev> <152474.patch.7d8a22436c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152474#discussion_r777007203
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ncnn/default.nix b/pkgs/development/libraries/ncnn/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchFromGitHub,
> +  cmake,
> +  opencv, protobuf }:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, cmake
, opencv
, protobuf
}:
```
