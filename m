From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.praw: 7.5.0 -> 7.6.0
Date: Wed, 11 May 2022 11:37:02 +0000
Message-ID: <172464.rc870194148@nixpkgs.nixlore.dev>
In-Reply-To: <172464.rc870021691@nixpkgs.nixlore.dev>
References: <172464@nixpkgs.nixlore.dev> <172464.rc870021691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172464#discussion_r870194148
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/praw/default.nix b/pkgs/development/python-modules/praw/default.nix
> @@ -15,7 +15,7 @@
>  
>  buildPythonPackage rec {
>    pname = "praw";
> -  version = "7.5.0";
> +  version = "7.6.0";
>    format = "setuptools";
>  
>    disabled = pythonOlder "3.6";

Yes, thanks for checking.
