From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.readmdict: init at 0.1.1
Date: Wed, 27 Sep 2023 22:53:35 +0000
Message-ID: <257437.rc1339307989@nixpkgs.nixlore.dev>
In-Reply-To: <257437.patch.a76135599c92@nixpkgs.nixlore.dev>
References: <257437@nixpkgs.nixlore.dev> <257437.patch.a76135599c92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257437#discussion_r1339307989
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/readmdict/default.nix b/pkgs/development/python-modules/readmdict/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  nativeBuildInputs = [
> +    poetry-core
> +  ];
> +
> +  propagatedBuildInputs = [
> +    python-lzo
> +  ];
> +

```suggestion

  nativeCheckInputs = [
    pytestCheckHook
  ]

```
