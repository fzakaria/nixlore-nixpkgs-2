From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:38:49 +0000
Message-ID: <120009.rc617363305@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.6079757a7a6e@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.6079757a7a6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617363305
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gemfileparser/default.nix b/pkgs/development/python-modules/gemfileparser/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "839592e49ea3fd985cec003ef58f8e77009a69ed7644a0c0acc94cf6dd9b8d6e";
> +  };
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
