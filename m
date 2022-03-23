From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ablog: init at 0.10.23
Date: Wed, 23 Mar 2022 02:44:58 +0000
Message-ID: <165187.rc832796389@nixpkgs.nixlore.dev>
In-Reply-To: <165187.patch.da264c508d28@nixpkgs.nixlore.dev>
References: <165187@nixpkgs.nixlore.dev> <165187.patch.da264c508d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165187#discussion_r832796389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ablog/default.nix b/pkgs/applications/misc/ablog/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    python-dateutil
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  nativeBuildInputs = with python3.pkgs; [ setuptools-scm ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
