From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 04:47:01 +0000
Message-ID: <142698.rc762510016@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.0af9db3847e5@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.0af9db3847e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762510016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytweening/default.nix b/pkgs/development/python-modules/pytweening/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    inherit pname version;
> +    sha256 = "sha256-hTMoLPcLMd6KBJnhz0IJMLABPHhxGIcrLsiZOCeS4uY=";
> +  };
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A set of tweening / easing functions implemented in Python.";

```suggestion
    description = "Set of tweening / easing functions implemented in Python";
```
