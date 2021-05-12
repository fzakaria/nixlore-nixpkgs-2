From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ics: fix build
Date: Wed, 12 May 2021 07:19:16 +0000
Message-ID: <122684.rc630786106@nixpkgs.nixlore.dev>
In-Reply-To: <122684.patch.7ebcacaebc6c@nixpkgs.nixlore.dev>
References: <122684@nixpkgs.nixlore.dev> <122684.patch.7ebcacaebc6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122684#discussion_r630786106
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ics/default.nix b/pkgs/development/python-modules/ics/default.nix
> @@ -9,21 +14,35 @@ buildPythonPackage rec {
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
> -    owner = "C4ptainCrunch";
> +    owner = "ics.py";
>      repo = "ics.py";

The upstream repo appears to be `github.com/ics-py/ics-py`
