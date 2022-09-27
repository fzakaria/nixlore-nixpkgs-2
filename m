From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnx: add Python support to runtime, package onnx-related Python packages
Date: Tue, 27 Sep 2022 18:05:29 +0000
Message-ID: <193188.rc981563140@nixpkgs.nixlore.dev>
In-Reply-To: <193188.patch.fa5c07ae4319@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev> <193188.patch.fa5c07ae4319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188#discussion_r981563140
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  meta = {
> +    description = "Convert scikit-learn models to ONNX";
> +    maintainers = with lib.maintainers; [ fridh ];
> +    license = with lib.licenses; [ asl20 ];
> +  };
> +
> +

NIT: extra newlines
```suggestion
```
