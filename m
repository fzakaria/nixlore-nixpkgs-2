From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Wed, 16 Aug 2023 08:25:30 +0000
Message-ID: <249297.rc1295554453@nixpkgs.nixlore.dev>
In-Reply-To: <249297.rc1294762763@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev> <249297.rc1294762763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#discussion_r1295554453
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "vgTf1HiD/R/1m24zq/vB+Dt2KzacfwePrfe1q0jB0qk=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    future
> +    pycryptodome
> +    six
> +  ];

Ah, I thought that would also suppress the `pythonImportsCheck = [ "baidubce" ]`
