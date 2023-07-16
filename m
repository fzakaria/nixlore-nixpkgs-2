From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: fix package testing
Date: Sun, 16 Jul 2023 22:13:23 +0000
Message-ID: <242575.rc1264754903@nixpkgs.nixlore.dev>
In-Reply-To: <242575.patch.b406d7e742ce@nixpkgs.nixlore.dev>
References: <242575@nixpkgs.nixlore.dev> <242575.patch.b406d7e742ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242575#discussion_r1264754903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/posthog/default.nix b/pkgs/development/python-modules/posthog/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    python-dateutil
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    mock
> +    freezegun
> +    pylint

```suggestion
```
We don't want to do linting
