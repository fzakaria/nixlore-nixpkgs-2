From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygmt: 0.6.0 -> 0.6.1
Date: Wed, 13 Apr 2022 07:51:25 +0000
Message-ID: <168359.rc849184492@nixpkgs.nixlore.dev>
In-Reply-To: <168359.patch.5850ce19a3cb@nixpkgs.nixlore.dev>
References: <168359@nixpkgs.nixlore.dev> <168359.patch.5850ce19a3cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168359#discussion_r849184492
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
> @@ -17,15 +17,15 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      owner = "GenericMappingTools";
>      repo = "pygmt";
> -    rev = "v${version}";
> -    sha256 = "sha256-QzqQKnANReSHIsDbiKSZ1ZgMgbj3NAfq4bmRQktnRjQ=";
> +    rev = "refs/tags/v${version}";

@ryantm I wonder why it adds `refs/tags/` here?
