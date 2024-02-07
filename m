From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] durdraw: init at 0.20.2, ansilove: init at 4.2.0, libansilove: init at 1.4.1
Date: Wed, 07 Feb 2024 07:32:07 +0000
Message-ID: <235730.rc1481004423@nixpkgs.nixlore.dev>
In-Reply-To: <235730.patch.d2b3097fadd4@nixpkgs.nixlore.dev>
References: <235730@nixpkgs.nixlore.dev> <235730.patch.d2b3097fadd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235730#discussion_r1481004423
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/durdraw/default.nix b/pkgs/applications/graphics/durdraw/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, python3Packages
> +, fetchFromGitHub
> +, ansilove
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "durdraw";
> +  version = "0.20.2";

```suggestion
  version = "0.20.2";
  pyproject = true;
```
and maybe add `setuptool` to `nativeBuildInputs`.
