From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: 4.0.12 -> 4.2.8
Date: Sun, 19 Jul 2020 14:48:35 +0000
Message-ID: <92719.rc456917701@nixpkgs.nixlore.dev>
In-Reply-To: <92719.patch.dbd0f3e957e6@nixpkgs.nixlore.dev>
References: <92719@nixpkgs.nixlore.dev> <92719.patch.dbd0f3e957e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92719#discussion_r456917701
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cheetah3/default.nix b/pkgs/development/python-modules/cheetah3/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +
> +  doCheck = false; # Circular dependency
> +
> +  meta = {
> +    homepage = http://www.cheetahtemplate.org/;
> +    description = "A template engine and code generation tool";
> +    license = lib.licenses.mit;
> +  };

What about adding yourself as the maintainer of the library? :)
