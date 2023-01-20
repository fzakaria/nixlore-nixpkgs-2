From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.ibis-framework: 3.2.0 -> 4.0.0
Date: Fri, 20 Jan 2023 12:25:35 +0000
Message-ID: <211683.rc1082451337@nixpkgs.nixlore.dev>
In-Reply-To: <211683.patch.c1205e4c48ea@nixpkgs.nixlore.dev>
References: <211683@nixpkgs.nixlore.dev> <211683.patch.c1205e4c48ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211683#discussion_r1082451337
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -93,31 +98,27 @@ buildPythonPackage rec {
>  
>    checkInputs = [
>      pytestCheckHook
> +    black

Please patch out the black tests. Updating black should not trigger to many rebuilds or cause regressions.
