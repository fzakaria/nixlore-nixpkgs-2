From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 09:42:16 +0000
Message-ID: <120009.rc617365747@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.4c77db5984d0@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.4c77db5984d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617365747
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/extractcode/default.nix b/pkgs/development/python-modules/extractcode/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    typecode
> +    patch
> +    extractcode-libarchive
> +    extractcode-7z
> +  ];
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
