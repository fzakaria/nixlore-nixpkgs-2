From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.moto: 1.3.14 -> 1.3.16
Date: Sun, 03 Jan 2021 17:07:11 +0000
Message-ID: <107838.rc551030500@nixpkgs.nixlore.dev>
In-Reply-To: <107838.rc551010458@nixpkgs.nixlore.dev>
References: <107838@nixpkgs.nixlore.dev> <107838.rc551010458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107838#discussion_r551030500
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/moto/default.nix b/pkgs/development/python-modules/moto/default.nix
> @@ -88,9 +88,8 @@ buildPythonPackage rec {
>                -e test_passthrough_requests
>    '';
>  
> -  # Disabling because of 20 failing tests due to https://github.com/spulec/moto/issues/2728
> -  # We should enable these as soon as possible again though. Note the issue
> -  # is unrelated to the docutils 0.16 bump.
> +  # Disabling because multiple tests still rely on boto, like

boto is not supported with 3.9 because it is dead and has been replaced by boto3
