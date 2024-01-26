From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Fri, 26 Jan 2024 17:25:36 +0000
Message-ID: <258392.rc1467923606@nixpkgs.nixlore.dev>
In-Reply-To: <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1467923606
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,17 +80,24 @@ let
> [...]
>    pname = "onnxruntime";
> -  version = "1.15.1";
> +  version = "1.16.3";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "onnxruntime";
> -    rev = "v${version}";

Why?
