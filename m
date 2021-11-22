From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.qcelemental: 0.23.0 -> 0.24.0, python3.pkgs.qcengine: 0.20.1 -> 0.21.0
Date: Mon, 22 Nov 2021 13:20:18 +0000
Message-ID: <146995.rc754270824@nixpkgs.nixlore.dev>
In-Reply-To: <146995.patch.51f4d2d2cd98@nixpkgs.nixlore.dev>
References: <146995@nixpkgs.nixlore.dev> <146995.patch.51f4d2d2cd98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146995#discussion_r754270824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcelemental/default.nix b/pkgs/development/python-modules/qcelemental/default.nix
> @@ -1,26 +1,41 @@
> [...]
> +    pint
> +    networkx
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +    pytest-cov
> +    pytest-runner

```suggestion
    pytestCheckHook
```
linters should not be run and please use the hook.
