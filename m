From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sat, 13 Aug 2022 18:10:13 +0000
Message-ID: <185430.rc945175316@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc945122524@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc945122524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r945175316
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
> @@ -184,4 +184,12 @@ in rec {
> [...]
> +
> +  unittestCheckHook = callPackage ({ }:
> +    makeSetupHook {
> +      name = "unittest-check-hook";
> +      substitutions = {
> +        inherit pythonCheckInterpreter;
> +      };
> +    } ./unittest-check-hook.sh) {};

I think I did this because the Sphinx hook wasn't -- done.
