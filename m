From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Sat, 29 Jun 2024 04:42:03 +0000
Message-ID: <255937.rc1659545242@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1659545242
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "fluent-pygments";
> +  inherit version;
> +  format = "setuptools";
> +
> +  inherit src;
> +  sourceRoot = "${src.name}/fluent.pygments";
> +
> +  disabled = pythonOlder "3.6";

We don't have python 3.6 now so they are all not needed. Also for others.
