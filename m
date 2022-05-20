From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.icontract: init at 2.6.1
Date: Fri, 20 May 2022 12:07:00 +0000
Message-ID: <173140.rc878075835@nixpkgs.nixlore.dev>
In-Reply-To: <173140.rc877310439@nixpkgs.nixlore.dev>
References: <173140@nixpkgs.nixlore.dev> <173140.rc877310439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173140#discussion_r878075835
X-GitHub-Login: SuperSandro2000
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

That was a bug in the updater. The repo has no branch named like the tag.
