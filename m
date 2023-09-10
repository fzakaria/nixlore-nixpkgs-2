From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python310Packages.fvcore: init at 0.1.5
Date: Sun, 10 Sep 2023 23:28:22 +0000
Message-ID: <215116.rc1320885212@nixpkgs.nixlore.dev>
In-Reply-To: <215116.rc1101496825@nixpkgs.nixlore.dev>
References: <215116@nixpkgs.nixlore.dev> <215116.rc1101496825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215116#discussion_r1320885212
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fvcore/default.nix b/pkgs/development/python-modules/fvcore/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "fvcore"
> +    "fvcore.nn"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Collection of common code that's shared among different research projects in FAIR computer vision team.";

```suggestion
    description = "Light-weight core library used in FAIR computer vision research projects";
```
