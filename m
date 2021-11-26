From: "kvark" <kvark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bikeshed: init at 3.3.2 & its dependencies
Date: Fri, 26 Nov 2021 14:29:03 +0000
Message-ID: <147036.rc757542791@nixpkgs.nixlore.dev>
In-Reply-To: <147036.rc757456234@nixpkgs.nixlore.dev>
References: <147036@nixpkgs.nixlore.dev> <147036.rc757456234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147036#discussion_r757542791
X-GitHub-Login: kvark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    pygments
> +    requests
> +    result
> +    setuptools
> +    tenacity
> +    widlparser
> +  ];
> +

For some reason, it's not able to run any tests (either here or the dependencies):
```
       > ============================= test session starts ==============================
       > platform linux -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
       > rootdir: /build/source
       > collected 0 items                                                              
       >
```

That's when I add `pytestCheckHook` to `checkInputs`.
