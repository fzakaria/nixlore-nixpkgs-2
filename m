From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin: fix python dependencies, uvloop: skip test
Date: Sun, 05 Mar 2023 19:43:02 +0000
Message-ID: <219701.rc1125722477@nixpkgs.nixlore.dev>
In-Reply-To: <219701.rc1125707811@nixpkgs.nixlore.dev>
References: <219701@nixpkgs.nixlore.dev> <219701.rc1125707811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219701#discussion_r1125722477
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uvloop/default.nix b/pkgs/development/python-modules/uvloop/default.nix
> @@ -8,7 +8,7 @@
>  , CoreServices
>  , ApplicationServices
>  
> -# Check Inputs
> +  # Check Inputs

As long as we don't agree on an autoformatter (by RFC, which is in progress) I'd like to keep it that way.
