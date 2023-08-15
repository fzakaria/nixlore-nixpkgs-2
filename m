From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Tue, 15 Aug 2023 09:49:29 +0000
Message-ID: <249297.rc1294397262@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294354286@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294354286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1294397262
X-GitHub-Login: happysalada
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

adding it as a separate package is fine IMO.
