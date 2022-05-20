From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Fri, 20 May 2022 10:46:23 +0000
Message-ID: <173140.rc878010352@nixpkgs.nixlore.dev>
In-Reply-To: <173140.rc877310439@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.rc877310439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r878010352
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/icontract/default.nix b/pkgs/development/python-modules/icontract/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  version = "2.6.1";
> +  format = "setuptools";
> +  disabled = pythonOlder "3.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "Parquery";
> +    repo = pname;
> +    rev = "refs/tags/v${version}";

This is intentional. See [here](https://github.com/NixOS/nixpkgs/commit/7f5915b04801f383a3504a011601e2fb09dfedf8)
