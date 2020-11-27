From: "fehnomenal" <fehnomenal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ifcopenshell: init at 0.6.0b
Date: Fri, 27 Nov 2020 09:07:42 +0000
Message-ID: <99246.rc531468347@nixpkgs.nixlore.dev>
In-Reply-To: <99246.rc531226859@nixpkgs.nixlore.dev>
References: <99246@nixpkgs.nixlore.dev> <99246.rc531226859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99246#discussion_r531468347
X-GitHub-Login: fehnomenal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcopenshell/default.nix b/pkgs/development/python-modules/ifcopenshell/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  buildInputs = [
> +    boost172
> +    icu
> +    pcre
> +    libxml2
> +  ];
> +
> +  patches = [

I hope you meant below src. If yes, done :)
