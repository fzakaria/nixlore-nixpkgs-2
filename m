From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-ninja: init at 0.22.2
Date: Fri, 15 Sep 2023 01:11:10 +0000
Message-ID: <255088.rc1326670630@nixpkgs.nixlore.dev>
In-Reply-To: <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
References: <255088@nixpkgs.nixlore.dev> <255088.patch.e3a6b0c4eb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255088#discussion_r1326670630
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ninja/default.nix b/pkgs/development/python-modules/django-ninja/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-oeisurp9seSn3X/5jFF9DMm9nU6uDYIU1b6/J3o2be0=";
> +  };
> +
> +  propagatedBuildInputs = [ django pydantic ];
> +
> +  nativeCheckInputs = [
> +    flit

```suggestion
  nativeBuildInputs = [
    flit-core
  ];

  nativeCheckInputs = [
```
`flit-core` should go to nativeBuildInputs.
