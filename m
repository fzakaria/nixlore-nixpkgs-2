From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 09:03:21 +0000
Message-ID: <249297.rc1294354286@nixpkgs.nixlore.dev>
In-Reply-To: <249297.patch.c746d37b5dff@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.patch.c746d37b5dff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294354286
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    six
> +  ];
> +
> +  meta = with lib; {
> +    description = "Baidu Cloud Engine Python SDK";
> +    homepage = "http://bce.baidu.com/";
> +    license = licenses.asl20;
> +  };

This package is a dependency of PaddleOCR, and may never be used by anything else. It has no documentation, and seems to be something Baidu-specific. Should I package it like this, or just nest it inside the PaddleOCR package?
