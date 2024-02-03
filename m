From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Sat, 03 Feb 2024 14:49:16 +0000
Message-ID: <258392.rc1477076577@nixpkgs.nixlore.dev>
In-Reply-To: <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.patch.3392575c4008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1477076577
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -74,17 +80,24 @@ let
> [...]
> +  version = "1.16.3";
>  
>    src = fetchFromGitHub {
>      owner = "microsoft";
>      repo = "onnxruntime";
> -    rev = "v${version}";
> -    sha256 = "sha256-SnHo2sVACc++fog7Tg6f2LK/Sv/EskFzN7RZS7D113s=";
> +    rev = "2ac381c55397dffff327cc6efecf6f95a70f90a1";

my preference
```suggestion
    rev = ""refs/tags/v${version}"";
```
