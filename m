From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Tue, 16 Mar 2021 07:57:37 +0000
Message-ID: <116429.rc594933024@nixpkgs.nixlore.dev>
In-Reply-To: <116429.patch.4cf943b531dc@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev> <116429.patch.4cf943b531dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#discussion_r594933024
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xstatic-font-awesome/default.nix b/pkgs/development/python-modules/xstatic-font-awesome/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  doCheck = false; # pypi version doesn't include tests
> +
> +  meta = {
> +    description = "Font Awesome icons packaged for setuptools";
> +    longDescription = ''
> +        Font Awesome icons packaged for setuptools

A `longDescription` identical to the short one doesn't make sense.
