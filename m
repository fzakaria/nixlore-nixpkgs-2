From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translatepy: init at 2.0
Date: Wed, 11 Aug 2021 08:47:49 +0000
Message-ID: <133457.rc686629238@nixpkgs.nixlore.dev>
In-Reply-To: <133457.patch.e03873107a59@nixpkgs.nixlore.dev>
References: <133457@nixpkgs.nixlore.dev> <133457.patch.e03873107a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133457#discussion_r686629238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyuseragents/default.nix b/pkgs/development/python-modules/pyuseragents/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Animenosekai";
> +    repo = "useragents";
> +    rev = "v${version}";
> +    sha256 = "D7Qs3vsfkRH2FDkbfakrR+FfWzQFiOCQM7q9AdJavyU=";
> +  };
> +
> +  nativeBuildInputs = [ pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
