From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Package python3Packages.pre-commit-hook-ensure-sops
Date: Thu, 23 Feb 2023 01:32:03 +0000
Message-ID: <209451.rc1115164552@nixpkgs.nixlore.dev>
In-Reply-To: <209451.r1310508806@nixpkgs.nixlore.dev>
References: <209451@nixpkgs.nixlore.dev> <209451.r1310508806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209451#discussion_r1115164552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix b/pkgs/development/python-modules/pre-commit-hook-ensure-sops/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # Test entrypoint
> +  checkPhase = ''
> +    $out/bin/pre-commit-hook-ensure-sops --help
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "pre-commit hook to ensure that files that should be encrypted with sops are";

```suggestion
    description = "pre-commit hook to ensure that files that should be encrypted with sops are";
```
