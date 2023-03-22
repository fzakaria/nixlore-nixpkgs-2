From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jupyterthemes: init at 0.20.0
Date: Wed, 22 Mar 2023 01:15:33 +0000
Message-ID: <217441.rc1144132666@nixpkgs.nixlore.dev>
In-Reply-To: <217441.patch.aa3072f20ebf@nixpkgs.nixlore.dev>
References: <217441@nixpkgs.nixlore.dev> <217441.patch.aa3072f20ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217441#discussion_r1144132666
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterthemes/default.nix b/pkgs/development/python-modules/jupyterthemes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  pname = "jupyterthemes";
> +  version = "0.20.0";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-Ko68DISyEquZufF1f8BYKj9Tkw06dbJJLZGnyLNqtB4=";
> +  };
> +
> +  doCheck = true;

```suggestion
```

This should be on by default for Python packages and does not need to be explicitly specified
