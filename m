From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maestral: enable darwin support
Date: Tue, 09 Apr 2024 07:10:53 +0000
Message-ID: <235871.rc1557060789@nixpkgs.nixlore.dev>
In-Reply-To: <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
References: <235871@nixpkgs.nixlore.dev> <235871.patch.600219a3db94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235871#discussion_r1557060789
X-GitHub-Login: SFrijters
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

Can you update the commit message to match the version number?
