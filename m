From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ledgerwallet: init at 0.1.2
Date: Sat, 21 Nov 2020 16:28:48 +0000
Message-ID: <104506.rc528214824@nixpkgs.nixlore.dev>
In-Reply-To: <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
References: <104506@nixpkgs.nixlore.dev> <104506.patch.9d3c9785effc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104506#discussion_r528214824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ledgerwallet/default.nix b/pkgs/development/python-modules/ledgerwallet/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0fb93h2wxm9as9rsywlgz2ng4wrlbjphn6mgbhj6nls2i86rrdxk";
> +  };
> +
> +  pythonImportsCheck = [ "ledgerwallet" ];
> +
> +  buildInputs = [ libusb ];
> +  propagatedBuildInputs = [ cryptography click construct ecdsa hidapi intelhex pillow protobuf requests tabulate ];

```suggestion
  buildInputs = [ libusb ];
  propagatedBuildInputs = [ cryptography click construct ecdsa hidapi intelhex pillow protobuf requests tabulate ];

  pythonImportsCheck = [ "ledgerwallet" ];
```

Just a nitpick.
