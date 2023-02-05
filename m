From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.accelerate: init at 0.16.0
Date: Sun, 05 Feb 2023 08:05:45 +0000
Message-ID: <214694.rc1096640375@nixpkgs.nixlore.dev>
In-Reply-To: <214694.patch.b447ddeec57f@nixpkgs.nixlore.dev>
References: <214694@nixpkgs.nixlore.dev> <214694.patch.b447ddeec57f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214694#discussion_r1096640375
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/accelerate/default.nix b/pkgs/development/python-modules/accelerate/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  nativeCheckInputs = [
> +    pytest
> +  ];
> +
> +  meta = with lib; {
> +    description = "A simple way to train and use PyTorch models with multi-GPU, TPU, mixed-precision";
> +    homepage = "https://github.com/huggingface/accelerate";
> +    license = with lib.licenses; [ asl20 ];

```suggestion
    license = lib.licenses.asl20;
```
