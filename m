From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Mon, 07 Mar 2022 11:23:38 +0000
Message-ID: <162538.rc820613127@nixpkgs.nixlore.dev>
In-Reply-To: <162538.r901553976@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.r901553976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r820613127
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sentry-sdk/default.nix b/pkgs/development/python-modules/sentry-sdk/default.nix
> @@ -126,6 +126,9 @@ buildPythonPackage rec {
>      "tests/integrations/chalice/"
>      # broken since rq-1.10.1: https://github.com/getsentry/sentry-python/issues/1274
>      "tests/integrations/rq/"
> +    # broken since pytest 7.0.1; AssertionError: previous item was not torn down properly
> +    "tests/utils/test_contextvars.py"
> +

```suggestion
```
nit
