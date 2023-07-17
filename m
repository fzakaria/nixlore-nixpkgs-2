From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nanoemoji: init at 0.15.1
Date: Mon, 17 Jul 2023 17:03:06 +0000
Message-ID: <243967.rc1265656524@nixpkgs.nixlore.dev>
In-Reply-To: <243967.patch.0e1c1dad5fb4@nixpkgs.nixlore.dev>
References: <243967@nixpkgs.nixlore.dev> <243967.patch.0e1c1dad5fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243967#discussion_r1265656524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nanoemoji/default.nix b/pkgs/tools/misc/nanoemoji/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    ufo2ft
> +    ufoLib2
> +    zopfli
> +  ];
> +
> +  nativeCheckInputs = with python3.pkgs; [
> +    pytestCheckHook
> +    pytest

```suggestion
```
included in pytestCheckHook
