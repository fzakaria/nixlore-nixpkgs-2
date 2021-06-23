From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanovna-saver: init at 0.3.7
Date: Wed, 23 Jun 2021 14:20:47 +0000
Message-ID: <101244.rc657151390@nixpkgs.nixlore.dev>
In-Reply-To: <101244.rc656621556@nixpkgs.nixlore.dev>
References: <101244@nixpkgs.nixlore.dev> <101244.rc656621556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101244#discussion_r657151390
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6389,6 +6389,16 @@ in {
> [...]
> +    version = "1.4.1";
> +    src = oldAttrs.src.override {
> +      inherit version;
> +      sha256 = "0ndw7zyxd2dj37775mc75zm4fcyiipnqxclc45mkpxy8lvrvpqfy";
> +    };
> +    doCheck = false;
> +    disabled = !isPy3k;
> +  });

fixed in https://github.com/NixOS/nixpkgs/pull/127910
