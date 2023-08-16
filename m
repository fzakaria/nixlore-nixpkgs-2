From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dronecan: init at 1.0.25
Date: Wed, 16 Aug 2023 14:45:42 +0000
Message-ID: <249525.rc1296029592@nixpkgs.nixlore.dev>
In-Reply-To: <249525.patch.fd1a11b1f6a6@nixpkgs.nixlore.dev>
References: <249525@nixpkgs.nixlore.dev> <249525.patch.fd1a11b1f6a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249525#discussion_r1296029592
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dronecan/default.nix b/pkgs/development/python-modules/dronecan/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.0.25";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0WKmVZwE6OgBckWWvPcn5BYqXMEt6Mr1P68UMHfRp4I=";
> +  };
> +
> +  doCheck = false;

The upstream repo seems to contains [tests](https://github.com/dronecan/pydronecan/tree/master/test).
