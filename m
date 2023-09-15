From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiopegelonline: init at 0.0.6
Date: Fri, 15 Sep 2023 22:06:14 +0000
Message-ID: <250625.rc1327829095@nixpkgs.nixlore.dev>
In-Reply-To: <250625.rc1302628331@nixpkgs.nixlore.dev>
References: <250625@nixpkgs.nixlore.dev> <250625.rc1302628331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250625#discussion_r1327829095
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiopegelonline/default.nix b/pkgs/development/python-modules/aiopegelonline/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "mib1185";
> +    repo = "aiopegelonline";
> +    rev = "refs/tagsv${version}";

Thanks for checking, updated.
