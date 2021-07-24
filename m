From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subprocess-tee: init at 0.3.2
Date: Sat, 24 Jul 2021 23:03:32 +0000
Message-ID: <130576.rc676054864@nixpkgs.nixlore.dev>
In-Reply-To: <130576.patch.e46127fb1c9d@nixpkgs.nixlore.dev>
References: <130576@nixpkgs.nixlore.dev> <130576.patch.e46127fb1c9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130576#discussion_r676054864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subprocess-tee/default.nix b/pkgs/development/python-modules/subprocess-tee/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pytestCheckHook
> +    enrich
> +  ];
> +
> +  checkPhase = ''
> +    pytest
> +  '';
> +

```suggestion
```
