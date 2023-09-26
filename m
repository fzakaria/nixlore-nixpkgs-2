From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mobi: init at 0.3.3
Date: Tue, 26 Sep 2023 19:56:22 +0000
Message-ID: <257440.rc1337710635@nixpkgs.nixlore.dev>
In-Reply-To: <257440.patch.85f94e7b1e3f@nixpkgs.nixlore.dev>
References: <257440@nixpkgs.nixlore.dev> <257440.patch.85f94e7b1e3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257440#discussion_r1337710635
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mobi/default.nix b/pkgs/development/python-modules/mobi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    setuptools
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    loguru
> +  ];
> +

Could you please add `pythonImportsCheck`?
