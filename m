From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.urllib3: remove obsolete SSL dependencies
Date: Fri, 19 Mar 2021 15:26:47 +0000
Message-ID: <116793.rc597769950@nixpkgs.nixlore.dev>
In-Reply-To: <116793.rc597485166@nixpkgs.nixlore.dev>
References: <116793@nixpkgs.nixlore.dev> <116793.rc597485166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116793#discussion_r597769950
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -23,7 +23,8 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    checkInputs = [ pytest mock tornado ];
> -  propagatedBuildInputs = [ pyopenssl cryptography idna certifi ipaddress pysocks ];

Actually, I don't see it imported at all. I see it used to be referenced in the documentation at some point.

https://github.com/urllib3/urllib3/commit/90ee766d9153e2f0def7ba903895d51a86c13b5f

> We install certifi on every version of Python because it's awesome
