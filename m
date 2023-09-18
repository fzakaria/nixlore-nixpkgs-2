From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mrsqm: init at 0.0.4
Date: Mon, 18 Sep 2023 03:41:58 +0000
Message-ID: <255532.rc1328225716@nixpkgs.nixlore.dev>
In-Reply-To: <255532.patch.32558a617a6a@nixpkgs.nixlore.dev>
References: <255532@nixpkgs.nixlore.dev> <255532.patch.32558a617a6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255532#discussion_r1328225716
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrsqm/default.nix b/pkgs/development/python-modules/mrsqm/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  disable = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-kg9GSgtBpnCF+09jyP5TRwZh0tifxx4WRtQGn8bLH8c=";
> +  };
> +
> +  buildInputs = [ fftw.dev ];

```suggestion
  buildInputs = [ fftw ];
```
