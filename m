From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.numdifftools: init at 0.9.39
Date: Wed, 25 Aug 2021 11:30:35 +0000
Message-ID: <102151.rc695662109@nixpkgs.nixlore.dev>
In-Reply-To: <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
References: <102151@nixpkgs.nixlore.dev> <102151.patch.39d78b67ecad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102151#discussion_r695662109
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/algopy/default.nix b/pkgs/development/python-modules/algopy/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    extension = "zip";
> +    sha256 = "1pxphhajk6b6kd0ich6jfwrvjv3rw7vz7dswb2iqz1g3zivgcmb9";
> +  };
> +
> +  checkInputs = [ python nose ];

Why do we need nose?

```suggestion
  checkInputs = [ nose ];
```
