From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 1.14.0 -> 2.1.2
Date: Wed, 17 Aug 2022 10:24:50 +0000
Message-ID: <182981.rc947755171@nixpkgs.nixlore.dev>
In-Reply-To: <182981.rc945132190@nixpkgs.nixlore.dev>
References: <182981@nixpkgs.nixlore.dev> <182981.rc945132190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182981#discussion_r947755171
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-wsgi-adapter/default.nix b/pkgs/development/python-modules/requests-wsgi-adapter/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    hash = "sha256-WncJ6Qq/SdGB9sMqo3eUU39yXeD23UI2K8jIyQgSyHg=";
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # tests are not contained in pypi-release

sadly the repository doesn't contain an releases/tags so then we would have to refer to a specific commit
