From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.allure-pytest: init at 2.9.45
Date: Tue, 16 Nov 2021 09:24:00 +0000
Message-ID: <142396.rc750070420@nixpkgs.nixlore.dev>
In-Reply-To: <142396.patch.17444e7a7643@nixpkgs.nixlore.dev>
References: <142396@nixpkgs.nixlore.dev> <142396.patch.17444e7a7643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142396#discussion_r750070420
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/allure-pytest/default.nix b/pkgs/development/python-modules/allure-pytest/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # we are skipping integration tests for now
> +    # the only suite remaining is acceptance tests
> +    py.test --basetemp=$baseTemp \
> +    --alluredir=$allureDir \
> +    -W ignore::pytest.PytestExperimentalApiWarning \
> +    -p pytester ./test/acceptance
> +
> +    flake8 src/ test/

```suggestion
```
