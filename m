From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotdl: init at 3.5.0
Date: Sun, 28 Mar 2021 00:12:22 +0000
Message-ID: <117782.rc602808393@nixpkgs.nixlore.dev>
In-Reply-To: <117782.rc602799059@nixpkgs.nixlore.dev>
References: <117782@nixpkgs.nixlore.dev> <117782.rc602799059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117782#discussion_r602808393
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytube/default.nix b/pkgs/development/python-modules/pytube/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "pytube";
> +    rev = "v${version}";
> +    sha256 = "0wjnhzmv1lxs3yb46ywmbqj3j60srsrs02f7c5v4d2zaw1mnc8zh";
> +  };
> +
> +  propagatedBuildInputs = [
> +    typing-extensions
> +  ];

https://github.com/pytube/pytube/pull/965
