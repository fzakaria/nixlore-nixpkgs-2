From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python39Packages.pyautogui: init at 0.9.53
Date: Fri, 03 Dec 2021 22:59:16 +0000
Message-ID: <142698.rc762333933@nixpkgs.nixlore.dev>
In-Reply-To: <142698.patch.98111a6214fc@nixpkgs.nixlore.dev>
References: <142698@nixpkgs.nixlore.dev> <142698.patch.98111a6214fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142698#discussion_r762333933
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymsgbox/default.nix b/pkgs/development/python-modules/pymsgbox/default.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "1.0.9";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "0kmd00w7p6maiyqpqqb2j8m6v2gh9c0h5i198pa02bc1c1m1321q";
> -    extension = "zip";
> +    sha256 = "sha256-IZQifei/96PW2lQYSHBaFV3LsqBu4SDZ8oCh1/USY/8=";
> +    # extension = "zip";

I don't see the value of keeping this as a comment, I think it is better to remove it.
