From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: 1.1.0 -> 1.2.0
Date: Thu, 23 Jun 2022 12:05:49 +0000
Message-ID: <178336.rc904937073@nixpkgs.nixlore.dev>
In-Reply-To: <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
References: <178336@nixpkgs.nixlore.dev> <178336.patch.9123ed5f368b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178336#discussion_r904937073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycsdr/default.nix b/pkgs/development/python-modules/pycsdr/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +    owner = "jketterl";
> +    repo = "pycsdr";
> +    rev = version;
> +    sha256 = "sha256-OyfcXCcbvOOhBUkbAba3ayPzpH5z2nJWHbR6GcrCMy8=";
> +  };
> +
> +  propagatedBuildInputs = [ csdr ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
