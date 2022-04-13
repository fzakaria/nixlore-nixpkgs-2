From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygmt: 0.6.0 -> 0.6.1
Date: Wed, 13 Apr 2022 17:57:34 +0000
Message-ID: <168359.rc849753305@nixpkgs.nixlore.dev>
In-Reply-To: <168359.rc849184492@nixpkgs.nixlore.dev>
References: <168359@nixpkgs.nixlore.dev> <168359.rc849184492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168359#discussion_r849753305
X-GitHub-Login: ryantm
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

@sikmir I guess that's what the default python updateScript does.
