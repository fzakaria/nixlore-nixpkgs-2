From: "olebedev" <olebedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bkyml: init at 1.4.3
Date: Tue, 18 May 2021 00:37:13 +0000
Message-ID: <122958.rc633952209@nixpkgs.nixlore.dev>
In-Reply-To: <122958.rc633699386@nixpkgs.nixlore.dev>
References: <122958@nixpkgs.nixlore.dev> <122958.rc633699386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122958#discussion_r633952209
X-GitHub-Login: olebedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bkyml/default.nix b/pkgs/tools/misc/bkyml/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    ruamel_yaml
> +    setuptools
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/bkyml/";

Fair call. My initial idea was to put a stable link that can't be broken after a while but unfortunately, the PyPI project allows owners to remove packages which makes the link `https://pypi.org/project/bkyml/` as unsafe as the `https://github.com/joscha/bkyml`. Updated in f80ee2a please have a look.
