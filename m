From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.catboost: 1.0.5 -> 1.1.1"
Date: Fri, 07 Apr 2023 00:10:49 +0000
Message-ID: <224873.rc1160346440@nixpkgs.nixlore.dev>
In-Reply-To: <224873.patch.78dad85b64a1@nixpkgs.nixlore.dev>
References: <224873@nixpkgs.nixlore.dev> <224873.patch.78dad85b64a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224873#discussion_r1160346440
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
> @@ -5,15 +5,15 @@
>  
>  buildPythonPackage rec {
>    pname = "catboost";
> -  version = "1.1.1";
> +  version = "1.0.5";

Please add a comment to prevent unintended updates of this package.
Also, add `# nixpkgs-update: no auto update` to prevent `@r-ryantm` to update this package
