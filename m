From: "planetbeldar" <planetbeldar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnetCorePackages.*_6_0: 6.0.0 -> 6.0.3
Date: Fri, 18 Mar 2022 14:51:58 +0000
Message-ID: <164276.rc830076328@nixpkgs.nixlore.dev>
In-Reply-To: <164276.rc830064584@nixpkgs.nixlore.dev>
References: <164276@nixpkgs.nixlore.dev> <164276.rc830064584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164276#discussion_r830076328
X-GitHub-Login: planetbeldar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/omnisharp-roslyn/default.nix b/pkgs/development/tools/omnisharp-roslyn/default.nix
> @@ -62,6 +62,21 @@ let
> [...]
> +@@ -1,5 +1,5 @@
> + {
> +     "sdk": {
> +-        "version": "6.0.100"
> ++        "version": "6.0"
> +     }
> + }
> +'';

I didn’t know of substituteInPlace. 
I’m going to submit a PR upgrading this package soon, I’ll make use of substituteInPlace while I’m at it, thanks.
