From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.domeneshop: 0.4.2 -> 0.4.3
Date: Tue, 15 Nov 2022 21:59:23 +0000
Message-ID: <200681.rc1023298868@nixpkgs.nixlore.dev>
In-Reply-To: <200681@nixpkgs.nixlore.dev>
References: <200681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200681#discussion_r1023298868
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -18,6 +18,26 @@
>  , trustme
>  }:
>  
> +let
> +  # https://github.com/urllib3/urllib3/issues/2680
> +  urllib3-secure-extra = buildPythonPackage rec {

Especially we should not inline the package here
