From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quodlibet: 4.5.0 -> 4.6.0
Date: Wed, 23 Aug 2023 12:29:45 +0000
Message-ID: <250955.rc1302943418@nixpkgs.nixlore.dev>
In-Reply-To: <250955.patch.acccb8f07bd0@nixpkgs.nixlore.dev>
References: <250955@nixpkgs.nixlore.dev> <250955.patch.acccb8f07bd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250955#discussion_r1302943418
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
> @@ -131,24 +118,24 @@ python3.pkgs.buildPythonApplication rec {
>      pytest-xdist
>    ]);
>  
> +  format = "pyproject";

I think most python packages keep this at the top right below `version` as far as I have seen.
