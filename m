From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] breezy: 3.2.1 -> 3.2.2
Date: Mon, 02 May 2022 14:48:10 +0000
Message-ID: <171174.rc862912692@nixpkgs.nixlore.dev>
In-Reply-To: <171174.patch.3219ff29a200@nixpkgs.nixlore.dev>
References: <171174@nixpkgs.nixlore.dev> <171174.patch.3219ff29a200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171174#discussion_r862912692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-tryavlQtBmN5NSlXb0m6iJFQhVT4XQm11tXtevfgxuQ=";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +

```suggestion

  # has no tests
  doCheck = false;

```
