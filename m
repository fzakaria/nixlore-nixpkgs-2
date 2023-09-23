From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fluent-pygments: init at 1.0
Date: Sat, 23 Sep 2023 11:13:09 +0000
Message-ID: <255937.rc1334969285@nixpkgs.nixlore.dev>
In-Reply-To: <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
References: <255937@nixpkgs.nixlore.dev> <255937.patch.0f861fa4c2c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255937#discussion_r1334969285
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-fluent/fluent-pygments.nix b/pkgs/development/python-modules/python-fluent/fluent-pygments.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.0";
> +  format = "wheel";
> +
> +  disabled = pythonOlder "3.5";
> +
> +  src = fetchPypi rec {
> +    inherit pname version format;
> +    sha256 = "sha256-YlyHqKI2LvMEFGsWHTWdz2Ur7Soa5IabVge44G0RfZc=";

The given hash is a SRI hash.

```suggestion
    hash = "sha256-YlyHqKI2LvMEFGsWHTWdz2Ur7Soa5IabVge44G0RfZc=";
```
