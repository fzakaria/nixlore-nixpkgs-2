From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python{27,310}Packages.deprecation: remove unittest2, break on Python 2
Date: Fri, 02 Dec 2022 02:07:39 +0000
Message-ID: <202236.rc1037723987@nixpkgs.nixlore.dev>
In-Reply-To: <202236.patch.e3dec2e789cd@nixpkgs.nixlore.dev>
References: <202236@nixpkgs.nixlore.dev> <202236.patch.e3dec2e789cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202236#discussion_r1037723987
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deprecation/default.nix b/pkgs/development/python-modules/deprecation/default.nix
> @@ -1,10 +1,8 @@
> [...]
>  , fetchpatch
>  , packaging
> -, python
> -, pythonAtLeast
> -, pythonOlder
> -, unittest2
>  , unittestCheckHook
>  }:

We should set disabled to true if python is older than 3.10.
