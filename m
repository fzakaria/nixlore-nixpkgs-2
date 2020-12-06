From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ufonormalizer: 0.4.2 -> 0.5.0
Date: Sun, 06 Dec 2020 17:32:40 +0000
Message-ID: <106054.rc537086398@nixpkgs.nixlore.dev>
In-Reply-To: <106054.patch.606bd9cef6b3@nixpkgs.nixlore.dev>
References: <106054@nixpkgs.nixlore.dev> <106054.patch.606bd9cef6b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106054#discussion_r537086398
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufonormalizer/default.nix b/pkgs/development/python-modules/ufonormalizer/default.nix
> @@ -1,15 +1,19 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "1rn64a0i151qk6h5f9pijcmja195i2d6f8jbi5h4xkgkinm9wwzj";
> +    sha256 = "1qc3389i2y16n1hjg4dzk821klzjipbh9c9yci70z51pp21mwwh5";
>      extension = "zip";
>    };
>  
> +  buildInputs = [ setuptools_scm ];

```suggestion
  nativeBuildInputs = [ setuptools_scm ];
```
