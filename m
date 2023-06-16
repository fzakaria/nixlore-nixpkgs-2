From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libretranslate: init at 1.3.11
Date: Fri, 16 Jun 2023 11:41:06 +0000
Message-ID: <228563.rc1232136998@nixpkgs.nixlore.dev>
In-Reply-To: <228563.patch.1f14c223acbe@nixpkgs.nixlore.dev>
References: <228563@nixpkgs.nixlore.dev> <228563.patch.1f14c223acbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228563#discussion_r1232136998
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translatehtml/default.nix b/pkgs/development/python-modules/translatehtml/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # required for import check to work (argostranslate)
> +  env = {
> +    XDG_DATA_HOME = "/tmp";
> +    XDG_CACHE_HOME = "/tmp";
> +  };
> +
> +  pythonImportsCheck = [ "translatehtml" ];

> translatehtml> Ran 0 tests in 0.000s

Disable check phase if there are no tests.
