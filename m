From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.django-debug-toolbar: init at 3.2.2
Date: Sun, 31 Oct 2021 23:00:09 +0000
Message-ID: <137662.rc739888669@nixpkgs.nixlore.dev>
In-Reply-To: <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
References: <137662@nixpkgs.nixlore.dev> <137662.patch.ffc27bb0db8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137662#discussion_r739888669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-debug-toolbar/default.nix b/pkgs/development/python-modules/django-debug-toolbar/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    runHook preCheck
> +
> +    # test
> +    ${python.interpreter} -m django test ${TEST_ARGS}
> +
> +    # coverage
> +    ${python.interpreter} --version
> +    ${python.interpreter} -b -W always -m coverage run -m django test -v2 ${TEST_ARGS}

```suggestion
    ${python.interpreter} -b -W always -m django test -v2 ${TEST_ARGS}
```
