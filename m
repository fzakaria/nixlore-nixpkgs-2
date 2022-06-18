From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.gifski: fix build
Date: Sat, 18 Jun 2022 23:38:22 +0000
Message-ID: <178147.rc901026846@nixpkgs.nixlore.dev>
In-Reply-To: <178147.rc900894541@nixpkgs.nixlore.dev>
References: <178147@nixpkgs.nixlore.dev> <178147.rc900894541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178147#discussion_r901026846
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -938,6 +938,21 @@ let
>    ];
>  
>    otherOverrides = old: new: {
> +    gifski = old.gifski.overrideDerivation( attrs: rec {

This is fine, it's unordered these days.
