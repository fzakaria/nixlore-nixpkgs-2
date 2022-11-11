From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refurb: init at 1.7.0
Date: Fri, 11 Nov 2022 10:24:55 +0000
Message-ID: <193309.rc1020087876@nixpkgs.nixlore.dev>
In-Reply-To: <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
References: <193309@nixpkgs.nixlore.dev> <193309.patch.7dafcde4520b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193309#discussion_r1020087876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/refurb/default.nix b/pkgs/development/tools/refurb/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    platformdirs
> +    pluggy
> +    py
> +    pycodestyle
> +    pyflakes
> +    pyparsing
> +    pytest
> +    pytest-cov

```suggestion
```
pytest is included in pytestCheckHOok and and we do not want to run cov with pytest-cov because it has no value for us and could even fail over time if upstream defines a minimal coverage.
