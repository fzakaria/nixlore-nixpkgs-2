From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixpkgs manual in CommonMark using sphinx+myst and jupyter-book
Date: Thu, 11 Nov 2021 16:59:27 +0000
Message-ID: <105036.rc747669128@nixpkgs.nixlore.dev>
In-Reply-To: <105036.patch.ee342b428541@nixpkgs.nixlore.dev>
References: <105036@nixpkgs.nixlore.dev> <105036.patch.ee342b428541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105036#discussion_r747669128
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/markdown-it-py/default.nix b/pkgs/development/python-modules/markdown-it-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "6143d11221495edbf71beb7e455821ae6c8f0156710a1b11812662ed6dbd165b";
> +  };
> +
> +  propagatedBuildInputs = [
> +    attrs
> +  ];
> +
> +  doCheck = false;

Why are tests disabled?
