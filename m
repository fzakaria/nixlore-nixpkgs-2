From: "babariviere" <babariviere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qmk: 0.0.52 -> 1.0.0
Date: Sun, 12 Sep 2021 15:18:12 +0000
Message-ID: <136976.rc706852729@nixpkgs.nixlore.dev>
In-Reply-To: <136976.rc706613579@nixpkgs.nixlore.dev>
References: <136976@nixpkgs.nixlore.dev> <136976.rc706613579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136976#discussion_r706852729
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qmk-dotty-dict/default.nix b/pkgs/development/python-modules/qmk-dotty-dict/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-O2EeOTZgv6poNcaOlHhLroD+B7hJCXi17KsDoNL8fqI=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  doCheck = false;

There is none. https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dotty-dict/default.nix
