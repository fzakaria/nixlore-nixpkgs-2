From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.urllib3: remove pyopenssl as it is no longer recommended
Date: Mon, 27 Jun 2022 01:44:15 +0000
Message-ID: <179159.rc906911122@nixpkgs.nixlore.dev>
In-Reply-To: <179159.rc906881734@nixpkgs.nixlore.dev>
References: <179159@nixpkgs.nixlore.dev> <179159.rc906881734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179159#discussion_r906911122
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -65,7 +64,7 @@ buildPythonPackage rec {
>  
>    passthru.optional-dependencies = {
>      brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
> -    secure = [ certifi cryptography idna pyopenssl ];
> +    secure = [ certifi cryptography idna ];

How about https://urllib3.readthedocs.io/en/latest/reference/contrib/pyopenssl.html
