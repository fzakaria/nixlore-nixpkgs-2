From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ratarmount: init at 0.14.0
Date: Sat, 16 Sep 2023 20:21:12 +0000
Message-ID: <253711.rc1328005486@nixpkgs.nixlore.dev>
In-Reply-To: <253711.r1630007510@nixpkgs.nixlore.dev>
References: <253711@nixpkgs.nixlore.dev> <253711.r1630007510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253711#discussion_r1328005486
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/indexed_gzip/default.nix b/pkgs/development/python-modules/indexed_gzip/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sha256 = "87d26062af4ac66927691b8c82afb961603cb5468593e95c964a9d3409ebfdc2";
> +  };
> +
> +  nativeBuildInputs = [ cython ];
> +
> +  buildInputs = [ zlib ];
> +
> +  checkInputs = [ pytest pytest-runner numpy nibabel ];

```suggestion
  nativeCheckInputs = [ pytestCheckHook pytest-runner numpy nibabel ];
```
