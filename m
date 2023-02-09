From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PoC: darwin.apple_sdk_11_0.gcc12Stdenv: init
Date: Thu, 09 Feb 2023 18:46:31 +0000
Message-ID: <215059.rc1101890042@nixpkgs.nixlore.dev>
In-Reply-To: <215059.patch.a5c6ab94e39f@nixpkgs.nixlore.dev>
References: <215059@nixpkgs.nixlore.dev> <215059.patch.a5c6ab94e39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215059#discussion_r1101890042
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -56,6 +56,21 @@ let
>      '';
>    };
>  
> +  mkClangStdenv = stdenv: let

Isn't the fact that this is Clang kind of superfluous, as it just uses the cc from the provided stdenv?
