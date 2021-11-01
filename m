From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qutip: init at 4.6.2
Date: Mon, 01 Nov 2021 14:38:12 +0000
Message-ID: <144102.rc740262601@nixpkgs.nixlore.dev>
In-Reply-To: <144102.patch.906f63375853@nixpkgs.nixlore.dev>
References: <144102@nixpkgs.nixlore.dev> <144102.patch.906f63375853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144102#discussion_r740262601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    scipy
> +    matplotlib
> +  ];
> +
> +  doCheck = true;
> +
> +  checkInputs = [
> +    pytest

```suggestion
    pytestCheckHook
```
