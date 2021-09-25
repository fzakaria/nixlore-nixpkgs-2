From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimpager: supply runtimeShell to Makefile
Date: Sat, 25 Sep 2021 17:15:09 +0000
Message-ID: <138985.rc716073031@nixpkgs.nixlore.dev>
In-Reply-To: <138985.rc714258250@nixpkgs.nixlore.dev>
References: <138985@nixpkgs.nixlore.dev> <138985.rc714258250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138985#discussion_r716073031
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimpager/build.nix b/pkgs/tools/misc/vimpager/build.nix
> @@ -18,6 +19,10 @@ stdenv.mkDerivation {
>      rev    = version;
>    };
>  
> +  postPatch = lib.optionalString (version != "2.06") ''

moved to `latest.nix` in [last push](https://github.com/NixOS/nixpkgs/compare/3fce78251c941a6d94dcee703a21d003be66be88..fda25f88d238899ecdc2b195e00855db24b761b7)
