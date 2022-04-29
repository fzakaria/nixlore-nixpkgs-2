From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python39Packages.fontmake: init at 3.3.0
Date: Fri, 29 Apr 2022 10:11:37 +0000
Message-ID: <170618.rc861671361@nixpkgs.nixlore.dev>
In-Reply-To: <170618.patch.ae3522a45331@nixpkgs.nixlore.dev>
References: <170618@nixpkgs.nixlore.dev> <170618.patch.ae3522a45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170618#discussion_r861671361
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphslib/default.nix b/pkgs/development/python-modules/glyphslib/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  src = fetchPypi{
> +    pname = "glyphsLib";
> +    inherit version format;
> +    dist = "py3";
> +    python = "py3";
> +    sha256 = "zoiNIISxdJIjQQncRse1tJ3Gg+9Tgku8K+GUzQ8w8iQ=";
> +  };

We could have merged this if you didn't change this to wheel. We where building from source before which is always preferable. Why do we want to patch the wheel if we can build it?
