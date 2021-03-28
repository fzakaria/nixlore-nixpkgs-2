From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spotdl: init at 3.5.0
Date: Sun, 28 Mar 2021 00:06:33 +0000
Message-ID: <117782.rc602807899@nixpkgs.nixlore.dev>
In-Reply-To: <117782.rc602799059@nixpkgs.nixlore.dev>
References: <117782@nixpkgs.nixlore.dev> <117782.rc602799059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117782#discussion_r602807899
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

Weird. I was looking at https://github.com/pytube/pytube/blob/v10.6.0/setup.py#L29.
