From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile: 2.2.7 -> 3.0.5
Date: Wed, 16 Jun 2021 01:30:36 +0000
Message-ID: <115419.rc652281111@nixpkgs.nixlore.dev>
In-Reply-To: <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
References: <115419@nixpkgs.nixlore.dev> <115419.patch.2abcb3c25d1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115419#discussion_r652281111
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
> @@ -0,0 +1,131 @@
> [...]
> +# Do either a coverage analysis build or a standard build.
> +(if coverageAnalysis != null
> +then coverageAnalysis
> +else stdenv.mkDerivation)
> +
> +  (rec {
> +    name = "guile-${version}";
> +    version = "2.2.7";

```suggestion
    pname = "guile";
    version = "2.2.7";
```
