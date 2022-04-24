From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gay: fix build
Date: Sun, 24 Apr 2022 17:07:53 +0000
Message-ID: <170062.rc857154529@nixpkgs.nixlore.dev>
In-Reply-To: <170062.patch.c083780b326a@nixpkgs.nixlore.dev>
References: <170062@nixpkgs.nixlore.dev> <170062.patch.c083780b326a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170062#discussion_r857154529
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -13,6 +13,12 @@ python3Packages.buildPythonApplication rec {
>      sha256 = "sha256-vouEFybcz27bcw/CpAGjFY8NYWQC+V0IE7h1a8XufZ0=";
>    };
>  
> +  preBuild = ''

Maybe it makes more sense to do this in postUnpack?
