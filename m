From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rauth: init at 0.7.2
Date: Mon, 10 Jul 2023 01:39:46 +0000
Message-ID: <242558.rc1257617807@nixpkgs.nixlore.dev>
In-Reply-To: <242558.rc1257604895@nixpkgs.nixlore.dev>
References: <242558@nixpkgs.nixlore.dev> <242558.rc1257604895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242558#discussion_r1257617807
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rauth/default.nix b/pkgs/development/python-modules/rauth/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  nativeCheckInputs = [
> +    flake8
> +  ];

@natsukium what do you thing of the latest force-push? I use the pypi release which doesn't apparently include any tests:
```
python3.10-rauth> make: *** No rule to make target 'check'.  Stop.
error: builder for '/nix/store/7ljybj0b9fz8nj5vy8a93zp9n7j4wims-python3.10-rauth-0.7.3.drv' failed with exit code 2
```
