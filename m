From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.embrace: init at 4.0.0
Date: Mon, 26 Jul 2021 19:26:14 +0000
Message-ID: <131425.rc676882432@nixpkgs.nixlore.dev>
In-Reply-To: <131425.rc676869411@nixpkgs.nixlore.dev>
References: <131425@nixpkgs.nixlore.dev> <131425.rc676869411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131425#discussion_r676882432
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/embrace/default.nix b/pkgs/development/python-modules/embrace/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-hKxXVwenf9EU6YUNS6xzSDW9VvVSlewakyd8Zse+kNs=";
> +  };
> +
> +  # embrace does not include its tests in the pypi dist archive
> +  doCheck = false;

Amended to use the upstream sources and enable the tests :+1:
