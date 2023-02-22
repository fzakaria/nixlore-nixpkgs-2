From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.radian: init at 0.6.4 and provide radianWrapper
Date: Wed, 22 Feb 2023 03:23:44 +0000
Message-ID: <217517.rc1113787072@nixpkgs.nixlore.dev>
In-Reply-To: <217517.patch.0f1483d1a261@nixpkgs.nixlore.dev>
References: <217517@nixpkgs.nixlore.dev> <217517.patch.0f1483d1a261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217517#discussion_r1113787072
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/lineedit/default.nix b/pkgs/development/python-modules/lineedit/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = [ pygments six wcwidth ];
> +
> +  nativeCheckInputs = [ pytestCheckHook pyte pexpect ptyprocess ];
> +
> +  meta = with lib; {
> +    description =
> +      "A readline library based on prompt_toolkit which supports multiple modes.";

```suggestion
    description = "A readline library based on prompt_toolkit which supports multiple modes";
```
