From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiogram: init at 2.25.1
Date: Sat, 22 Jul 2023 20:54:53 +0000
Message-ID: <244909.rc1271342088@nixpkgs.nixlore.dev>
In-Reply-To: <244909.patch.029a3f43989f@nixpkgs.nixlore.dev>
References: <244909@nixpkgs.nixlore.dev> <244909.patch.029a3f43989f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244909#discussion_r1271342088
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-filter/default.nix b/pkgs/development/python-modules/magic-filter/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = with lib; {
> +    description = "Magic filter based on dynamic attribute getter";
> +    homepage = "https://github.com/aiogram/magic-filter";

```suggestion
    homepage = "https://github.com/aiogram/magic-filter";
    changelog = "https://github.com/aiogram/magic-filter/releases/tag/v${version}";
```
