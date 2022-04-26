From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 00:13:19 +0000
Message-ID: <170346.rc858117114@nixpkgs.nixlore.dev>
In-Reply-To: <170346@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858117114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/fix-python-deps.sh b/pkgs/development/interpreters/python/hooks/fix-python-deps.sh
> @@ -0,0 +1,76 @@
> [...]
> +#     …
> +#     nativeBuildInputs = [ pythonPackages.fixPythonDepsHook ];
> +#
> +#     # Already the default, only change if necessary
> +#     requirementsTxt = "requirements.txt";
> +#
> +#     # This will remove the upperbound version of the package
> +#     # e.g.: abc>1<=2 -> abc>1

```suggestion
#     # e.g.: abc>1,<=2 -> abc>1
```
Isn't that the normal syntax?

---
How about ``==``, ``!=``, ``<`` and ``>``?
