From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Thu, 29 Apr 2021 23:01:05 +0000
Message-ID: <115189.rc623455714@nixpkgs.nixlore.dev>
In-Reply-To: <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
References: <115189@nixpkgs.nixlore.dev> <115189.patch.0a13e98fe887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189#discussion_r623455714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socks/default.nix b/pkgs/development/python-modules/python-socks/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-12BleXJQ7cS3c8IFz6PEg0MB/bJ6ZQR40dc5bK/FM/o=";
> +  };
> +
> +  checkInputs = [ trio curio async-timeout ];
> +

```suggestion

  pythonImportsCheck = [ "python_socks" ];

```
