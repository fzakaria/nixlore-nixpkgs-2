From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Thu, 11 Apr 2024 13:24:11 +0000
Message-ID: <235871.rc1561019400@nixpkgs.nixlore.dev>
In-Reply-To: <235871.rc1557060789@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.rc1557060789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1561019400
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rubicon-objc/default.nix b/pkgs/development/python-modules/rubicon-objc/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, setuptools
> +, setuptools-scm
> +, unittestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "rubicon-objc";
> +  version = "0.4.8";

Good catch, thanks!
