From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.spacy: 3.2.1 fix
Date: Sat, 08 Jan 2022 23:14:14 +0000
Message-ID: <153771.rc780716262@nixpkgs.nixlore.dev>
In-Reply-To: <153771.patch.a0ba92896ba7@nixpkgs.nixlore.dev>
References: <153771@nixpkgs.nixlore.dev> <153771.patch.a0ba92896ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153771#discussion_r780716262
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spacy-loggers/default.nix b/pkgs/development/python-modules/spacy-loggers/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pythonImportsCheck = [ "spacy_loggers" ];
> +
> +  # skipping the checks, becaus it requires a cycle dependency to spacy as well.
> +  doCheck = false;
> +
> +  checkInputs = [
> +    pytest
> +  ];

Unittests are not executed.

```suggestion
```
