From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tribler: 7.4.4 -> 7.10.0
Date: Fri, 05 Nov 2021 14:52:05 +0000
Message-ID: <128145.rc743730145@nixpkgs.nixlore.dev>
In-Reply-To: <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
References: <128145@nixpkgs.nixlore.dev> <128145.patch.2d083acf666f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128145#discussion_r743730145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/apispec/3.nix b/pkgs/development/python-modules/apispec/3.nix
> @@ -0,0 +1,43 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "d23ebd5b71e541e031b02a19db10b5e6d5ef8452c552833e3e1afc836b40b1ad";
> +  };
> +
> +  pythonImportsCheck = [
> +    "apispec"
> +  ];

That should be after checkInputs and before meta.
