From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:26:32 +0000
Message-ID: <228099.rc1364495469@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.1e0460a07291@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.1e0460a07291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364495469
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphtools/default.nix b/pkgs/development/python-modules/glyphtools/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-PXwXHWMJbsi6ZtN+daaXAnlw3gV5DFAhyRxdBa7UP+M=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    beziers
> +    glyphslib
> +    numpy
> +  ];

Nit: Usually in Python's `.pkgs`, explicitly enable or disable tests with `doCheck`. Could you verify that indeed tests are being run here (with the default `doCheck = true` value)?
