From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.screed: init at 1.1.1
Date: Tue, 03 Jan 2023 16:46:24 +0000
Message-ID: <205878.rc1060766264@nixpkgs.nixlore.dev>
In-Reply-To: <205878.patch.105c76e711cb@nixpkgs.nixlore.dev>
References: <205878@nixpkgs.nixlore.dev> <205878.patch.105c76e711cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205878#discussion_r1060766264
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/screed/default.nix b/pkgs/development/python-modules/screed/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-TDxF6AePMFY7areAJ9/++HSrEgdiWj7rVf8TooJthCY=";
> +  };
> +
> +  buildInputs = [ setuptools-scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
