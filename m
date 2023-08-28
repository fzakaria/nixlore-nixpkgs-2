From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.impacket: 0.10.0 -> 0.11.0
Date: Mon, 28 Aug 2023 22:25:32 +0000
Message-ID: <248901.rc1308017011@nixpkgs.nixlore.dev>
In-Reply-To: <248901.patch.2baed3b75fed@nixpkgs.nixlore.dev>
References: <248901@nixpkgs.nixlore.dev> <248901.patch.2baed3b75fed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248901#discussion_r1308017011
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/impacket/default.nix b/pkgs/development/python-modules/impacket/default.nix
> @@ -1,6 +1,8 @@
>  { lib
>  , buildPythonPackage
>  , chardet
> +, charset-normalizer

Looks like `chardet` can be removed according to https://github.com/fortra/impacket/pull/1359.
