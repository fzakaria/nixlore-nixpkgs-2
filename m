From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Sun, 05 Dec 2021 04:47:27 +0000
Message-ID: <142698.rc762510065@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.e52be73c2dbd@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.e52be73c2dbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762510065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscreeze/default.nix b/pkgs/development/python-modules/pyscreeze/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [
> +    pillow
> +  ];
> +
> +  meta = with lib; {
> +    description = "PyScreeze is a simple, cross-platform screenshot module for Python 2 and 3.";

```suggestion
    description = "PyScreeze is a simple, cross-platform screenshot module for Python";
```
