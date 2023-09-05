From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx-graphsurgeon: init at 0.3.25
Date: Tue, 05 Sep 2023 21:17:02 +0000
Message-ID: <213907.rc1316414711@nixpkgs.nixlore.dev>
In-Reply-To: <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
References: <213907@nixpkgs.nixlore.dev> <213907.patch.5534a65f3577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213907#discussion_r1316414711
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/onnx-graphsurgeon/default.nix b/pkgs/development/python-modules/onnx-graphsurgeon/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    hash = "sha256-IvfMj1/m8NXEOHQdGTFMCy4ra1DuxFCEIDWvwymh7PU=";
> +    sparseCheckout = [
> +      "tools/onnx-graphsurgeon"
> +    ];
> +  };
> +
> +  preBuild = "cd tools/onnx-graphsurgeon";
> +

There is currently a push to make this explicit, in hopes of removing this default in the future. :)
```suggestion

  nativeBuildInputs = [
    setuptools
  ];

```
