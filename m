From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3.pkgs.scancode-toolkit: init at 21.3.31
Date: Wed, 21 Apr 2021 00:09:33 +0000
Message-ID: <120009.rc617113485@nixpkgs.nixlore.dev>
In-Reply-To: <120009.patch.3eb8428c86b0@nixpkgs.nixlore.dev>
References: <120009@nixpkgs.nixlore.dev> <120009.patch.3eb8428c86b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120009#discussion_r617113485
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/normality/default.nix b/pkgs/development/python-modules/normality/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  ];
> +
> +  # tests fail with "ModuleNotFoundError: No module named 'test.test'"
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Micro-library to normalize text strings";
> +    homepage = "http://github.com/pudo/normality";

```suggestion
    homepage = "https://github.com/pudo/normality";
```
