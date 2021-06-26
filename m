From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hy: 0.19.0 -> 1.0a1 and improvements
Date: Sat, 26 Jun 2021 17:04:27 +0000
Message-ID: <128123.rc659193042@nixpkgs.nixlore.dev>
In-Reply-To: <128123.patch.30a15dbc5e6c@nixpkgs.nixlore.dev>
References: <128123@nixpkgs.nixlore.dev> <128123.patch.30a15dbc5e6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128123#discussion_r659193042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/builder.nix b/pkgs/development/interpreters/hy/builder.nix
> @@ -0,0 +1,40 @@
> [...]
> +  # Hy does not include tests in the source distribution from PyPI, so only test executable.
> +  checkPhase = ''
> +    $out/bin/hy --help > /dev/null
> +  '';
> +
> +  meta = with lib; {
> +    description = "A LISP dialect embedded in Python";
> +    homepage = "http://hylang.org/";

```suggestion
    homepage = "https://docs.hylang.org/en/alpha/";
```
