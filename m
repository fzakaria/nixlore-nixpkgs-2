From: "jnetod" <jnetod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] imapsync: 1.727 -> 2.140
Date: Thu, 19 Aug 2021 00:58:37 +0000
Message-ID: <128462.rc691701049@nixpkgs.nixlore.dev>
In-Reply-To: <128462.patch.b0a2c93d826b@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev> <128462.patch.b0a2c93d826b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462#discussion_r691701049
X-GitHub-Login: jnetod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -16441,6 +16455,19 @@ let
>      };
>    };
>  
> +  PAR = buildPerlPackage {

Not needed.
