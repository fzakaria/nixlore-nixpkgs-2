From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: Fix compilation [ZHF]
Date: Tue, 11 May 2021 12:42:56 +0000
Message-ID: <122453.rc630130420@nixpkgs.nixlore.dev>
In-Reply-To: <122453.patch.8fe0744dd152@nixpkgs.nixlore.dev>
References: <122453@nixpkgs.nixlore.dev> <122453.patch.8fe0744dd152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122453#discussion_r630130420
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/bochs/default.nix b/pkgs/applications/virtualization/bochs/default.nix
> @@ -26,7 +26,11 @@ stdenv.mkDerivation rec {
>      sha256 = "0ql8q6y1k356li1g9gbvl21448mlxphxxi6kjb2b3pxvzd0pp2b3";
>    };
>  
> -  patches = [ ./bochs-2.6.11-glibc-2.26.patch ./fix-build-smp.patch ];
> +  patches = [

According to our beloved bots, we need to put explicit comments.

Just add ```Self-explanatory``` to them.
