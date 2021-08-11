From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translatepy: init at 2.0
Date: Wed, 11 Aug 2021 08:48:01 +0000
Message-ID: <133457.rc686629385@nixpkgs.nixlore.dev>
In-Reply-To: <133457.patch.632730c76ded@nixpkgs.nixlore.dev>
References: <133457@nixpkgs.nixlore.dev> <133457.patch.632730c76ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133457#discussion_r686629385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/translatepy/default.nix b/pkgs/development/python-modules/translatepy/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  propagatedBuildInputs = [
> +    requests
> +    beautifulsoup4
> +    pyuseragents
> +    inquirer
> +  ];
> +
> +  nativeBuildInputs = [ pytestCheckHook ];

```suggestion
  checkInputs = [ pytestCheckHook ];
```
