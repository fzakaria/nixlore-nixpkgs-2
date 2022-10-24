From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EasyOCR: init at 1.6.2
Date: Mon, 24 Oct 2022 17:44:50 +0000
Message-ID: <196693.rc1003589920@nixpkgs.nixlore.dev>
In-Reply-To: <196693.rc1002428258@nixpkgs.nixlore.dev>
References: <196693@nixpkgs.nixlore.dev> <196693.rc1002428258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196693#discussion_r1003589920
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/EasyOCR/default.nix b/pkgs/development/python-modules/EasyOCR/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pyaml
> +    pyclipper
> +    pytorch
> +    scipy
> +    shapely
> +  ];
> +
> +  doCheck = false; # fails as cannot find correct onnx dep

I fixed onnx (NixOS/nixpkgs#197194), so could you include it?
