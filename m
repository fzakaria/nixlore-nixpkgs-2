From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [staging-next] python3Packages:*, fixes
Date: Wed, 21 Apr 2021 03:27:15 +0000
Message-ID: <119819.rc617174887@nixpkgs.nixlore.dev>
In-Reply-To: <119819.patch.76028ef7a869@nixpkgs.nixlore.dev>
References: <119819@nixpkgs.nixlore.dev> <119819.patch.76028ef7a869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119819#discussion_r617174887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
> @@ -16,6 +16,7 @@ buildPythonPackage rec {
>    ];
>  
>    checkInputs = [
> +    hypothesis
>      pytest

That could be switched to pytestCheckHook.
