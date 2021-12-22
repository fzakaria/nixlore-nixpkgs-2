From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Wed, 22 Dec 2021 20:56:28 +0000
Message-ID: <151819.rc774174558@nixpkgs.nixlore.dev>
In-Reply-To: <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.patch.ab64a1a9cbdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r774174558
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jmp/default.nix b/pkgs/development/python-modules/jmp/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  # Test uses unsupported pytest
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "jmp" ];
> +
> +  meta = with lib; {
> +    description = "JMP is a Mixed Precision library for JAX.";

```suggestion
    description = "Mixed Precision library for JAX";
```
