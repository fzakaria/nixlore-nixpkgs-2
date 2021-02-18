From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.packageurl: init at 0.9.4
Date: Thu, 18 Feb 2021 19:05:11 +0000
Message-ID: <113597.rc578675827@nixpkgs.nixlore.dev>
In-Reply-To: <113597.patch.7a9e93d211d3@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev> <113597.patch.7a9e93d211d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597#discussion_r578675827
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packageurl-python/default.nix b/pkgs/development/python-modules/packageurl-python/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0mpvj8imsaqhrgfq1cxx16flc5201y78kqa7bh2i5zxsc29843mx";
> +  };
> +
> +  meta = with lib; {
> +    description = "A parser and builder for purl aka 'Package URLs' for Python 2 and 3.";

```suggestion
    description = "A parser and builder for purl aka 'Package URLs' for Python 2 and 3";
```

see https://nixos.org/manual/nixpkgs/unstable/#sec-standard-meta-attributes

Personally I would even go a step further and get rid of "purl" and the Python releases: 

```suggestion
    description = "Python parser and builder for package URLs";
```
