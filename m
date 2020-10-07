From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: Bump all packages
Date: Wed, 07 Oct 2020 17:04:51 +0000
Message-ID: <99961.rc501172576@nixpkgs.nixlore.dev>
In-Reply-To: <99961.patch.c5e8dbc4f1ee@nixpkgs.nixlore.dev>
References: <99961@nixpkgs.nixlore.dev> <99961.patch.c5e8dbc4f1ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99961#discussion_r501172576
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/asterisk/default.nix b/pkgs/servers/asterisk/default.nix
> @@ -78,14 +79,9 @@ let
>      };
>    };
>  
> -  pjproject_2_7_1 = fetchurl {

why not just fetch this from github https://github.com/pjsip/pjproject/releases?
