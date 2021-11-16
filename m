From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] testEqualDerivation: init
Date: Tue, 16 Nov 2021 12:48:30 +0000
Message-ID: <126718.rc750238431@nixpkgs.nixlore.dev>
In-Reply-To: <126718.patch.c555a4e32990@nixpkgs.nixlore.dev>
References: <126718@nixpkgs.nixlore.dev> <126718.patch.c555a4e32990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126718#discussion_r750238431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/test-equal-derivation.nix b/pkgs/build-support/test-equal-derivation.nix
> @@ -0,0 +1,31 @@
> [...]
> +      nativeBuildInputs = [ nix-diff ];
> +    } ''
> +      echo "$assertion"
> +      echo "However, the derivations differ:"
> +      echo
> +      echo nix-diff $drvA $drvB
> +      nix-diff $drvA $drvB
> +      false

```suggestion
      exit
```
