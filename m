From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinned a few packages that relied on pyjwt1
Date: Tue, 18 May 2021 11:30:24 +0000
Message-ID: <123430.rc634289292@nixpkgs.nixlore.dev>
In-Reply-To: <123430.patch.0455f5bc1a7c@nixpkgs.nixlore.dev>
References: <123430@nixpkgs.nixlore.dev> <123430.patch.0455f5bc1a7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123430#discussion_r634289292
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mwoauth/default.nix b/pkgs/development/python-modules/mwoauth/default.nix
> @@ -1,7 +1,7 @@
>  { lib
>  , buildPythonPackage
>  , six
> -, pyjwt
> +, pyjwt1

https://github.com/mediawiki-utilities/python-mwoauth/pull/43 is mentioning that PyJWT > 2 works.
