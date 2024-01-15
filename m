From: "cbourjau" <cbourjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: 1.15.1 -> 1.16.3
Date: Mon, 15 Jan 2024 23:44:45 +0000
Message-ID: <258392.rc1452805613@nixpkgs.nixlore.dev>
In-Reply-To: <258392.rc1451934938@nixpkgs.nixlore.dev>
References: <258392@nixpkgs.nixlore.dev> <258392.rc1451934938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258392#discussion_r1452805613
X-GitHub-Login: cbourjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -66,25 +74,29 @@ let
> [...]
> +    rev = "v1.14.0";
> +    hash = "sha256-t0RchAHTJbuI5YW4uyBPykTvcjy90JW9AOPNjIhwh6U=";
> +  };
> +
> +  onnx = fetchFromGitHub {
> +    owner = "onnx";
> +    repo = "onnx";
> +    rev = "refs/tags/v1.14.1";

The dependency is pinned upstream. 1.16.3 uses ONNX version 1.14.1.
