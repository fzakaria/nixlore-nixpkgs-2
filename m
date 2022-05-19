From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Thu, 19 May 2022 17:05:35 +0000
Message-ID: <173140.rc877310103@nixpkgs.nixlore.dev>
In-Reply-To: <173140.patch.17ce82cf813a@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.patch.17ce82cf813a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r877310103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +
> +    mypy
> +    pylint
> +    yapf
> +    tox

```suggestion
```
we don't want to use any venvs.
