From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] topydo: apply patch to fix test
Date: Sun, 14 May 2023 22:20:11 +0000
Message-ID: <231914.rc1193217931@nixpkgs.nixlore.dev>
In-Reply-To: <231914.patch.f0284ab4d846@nixpkgs.nixlore.dev>
References: <231914@nixpkgs.nixlore.dev> <231914.patch.f0284ab4d846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231914#discussion_r1193217931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/topydo/default.nix b/pkgs/applications/misc/topydo/default.nix
> @@ -1,29 +1,41 @@
> [...]
> +      hash = "sha256-JpyQfryWSoJDdyzbrESWY+RmRbDw1myvTlsFK7+39iw=";
> +    })
> +  ];
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    freezegun
> +    mock
> +    pylint

```suggestion
```
we don't want to lint
