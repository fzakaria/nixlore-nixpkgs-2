From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpagentparser: init at 1.9.1
Date: Sun, 16 Jan 2022 14:48:34 +0000
Message-ID: <155217.rc785452215@nixpkgs.nixlore.dev>
In-Reply-To: <155217.patch.bc53afc57441@nixpkgs.nixlore.dev>
References: <155217@nixpkgs.nixlore.dev> <155217.patch.bc53afc57441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155217#discussion_r785452215
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpagentparser/default.nix b/pkgs/development/python-modules/httpagentparser/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  # PyPi version does not include test directory
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "httpagentparser" ];
> +
> +  meta = with lib; {
> +    homepage = "https://pypi.org/project/httpagentparser/";

```suggestion
    homepage = "https://github.com/shon/httpagentparser";
```

The URL on PyPI is not longer valid.
