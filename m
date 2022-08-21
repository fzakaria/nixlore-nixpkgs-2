From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bucketstore: init at 0.2.2
Date: Sun, 21 Aug 2022 03:21:31 +0000
Message-ID: <187194.rc950780374@nixpkgs.nixlore.dev>
In-Reply-To: <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
References: <187194@nixpkgs.nixlore.dev> <187194.patch.95b72e4231fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187194#discussion_r950780374
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bucketstore/default.nix b/pkgs/development/python-modules/bucketstore/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "sha256-BtoyGqFbeBhGQeXnmeSfiuJLZtXFrK26WO0SDlAtKG4=";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    moto
> +  ];
> +  propagatedBuildInputs = [ boto3 ];

```suggestion
  propagatedBuildInputs = [ boto3 ];

  checkInputs = [
    pytestCheckHook
    moto
  ];
```
