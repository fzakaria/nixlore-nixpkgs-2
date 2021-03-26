From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.adafruit-platformdetect: 3.4.0 -> 3.4.1
Date: Fri, 26 Mar 2021 11:07:40 +0000
Message-ID: <117653.rc602195125@nixpkgs.nixlore.dev>
In-Reply-To: <117653.patch.751c2338bd3e@nixpkgs.nixlore.dev>
References: <117653@nixpkgs.nixlore.dev> <117653.patch.751c2338bd3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117653#discussion_r602195125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/adafruit-platformdetect/default.nix b/pkgs/development/python-modules/adafruit-platformdetect/default.nix
> @@ -5,12 +5,13 @@
> [...]
> -  version = "3.4.0";
> +  pname = "adafruit-platformdetect";
> +  version = "3.4.1";
>  
>    src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "sha256-+rZUIZA2P7NZ4jbJsenGlD0OZi5fXFQ/Y5vJo4bmvMo=";
> +    pname = "Adafruit-PlatformDetect"

```suggestion
    pname = "Adafruit-PlatformDetect";
```
