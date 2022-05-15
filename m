From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Sun, 15 May 2022 12:16:47 +0000
Message-ID: <173140.rc873160555@nixpkgs.nixlore.dev>
In-Reply-To: <173140.patch.4ec57fea9c4f@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.patch.4ec57fea9c4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r873160555
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpcontracts/default.nix b/pkgs/development/python-modules/dpcontracts/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "deadpixi";
> +    repo = "contracts";
> +    rev = version;
> +    hash = "sha256-FygJPXo7lZ9tlfqY6KmPJ3PLIilMGLBr3013uj9hCEs=";
> +  };
> +
> +  # package does not have any tests

```suggestion
  # package does not have any tests
  doCheck = false;
```
