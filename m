From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] syncplay: fix client tls support
Date: Sat, 17 Jun 2023 08:36:10 +0000
Message-ID: <238076.rc1232993997@nixpkgs.nixlore.dev>
In-Reply-To: <238076.patch.b88ce3f36742@nixpkgs.nixlore.dev>
References: <238076@nixpkgs.nixlore.dev> <238076.patch.b88ce3f36742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238076#discussion_r1232993997
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pem/default.nix b/pkgs/development/python-modules/pem/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    pretend
> +    pyopenssl
> +    pytestCheckHook
> +    twisted
> +    twisted.optional-dependencies.tls
> +  ];
> +
> +# doCheck = false;

```suggestion
```
