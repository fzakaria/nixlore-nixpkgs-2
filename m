From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.logilab-common: 1.6.1 -> 1.9.7
Date: Sat, 26 Nov 2022 17:45:51 +0000
Message-ID: <202157.rc1032815018@nixpkgs.nixlore.dev>
In-Reply-To: <202157.rc1029901857@nixpkgs.nixlore.dev>
References: <202157@nixpkgs.nixlore.dev> <202157.rc1029901857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202157#discussion_r1032815018
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bugzilla/default.nix b/pkgs/development/python-modules/bugzilla/default.nix
> @@ -11,7 +17,7 @@ buildPythonPackage rec {
>      sha256 = "0q8c3k0kdnd11g2s56cp8va9365x0xfr2m2zn9fgxjijdyhwdic5";
>    };
>  
> -  buildInputs = [ pep8 coverage logilab_common ];
> +  buildInputs = [ pep8 coverage logilab-common ];

Done! It turns out logilab-common is no longer needed either.
