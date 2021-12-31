From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Packaged extra JAX libs
Date: Fri, 31 Dec 2021 16:13:18 +0000
Message-ID: <152754.rc777029127@nixpkgs.nixlore.dev>
In-Reply-To: <152754.rc776888730@nixpkgs.nixlore.dev>
References: <152754@nixpkgs.nixlore.dev> <152754.rc776888730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152754#discussion_r777029127
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "0jfqj5150braj4ybnifc6b8mp0w2j93li6bm20lcd7a19qs0lkk2";
> +  };
> +
> +  buildInputs = [
> +    poetry
> +  ];

Done.
