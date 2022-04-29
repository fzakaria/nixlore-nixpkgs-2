From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnuradio3_8.pkgs.osmosdr: reduce closure size in total by ~300MB
Date: Fri, 29 Apr 2022 10:12:42 +0000
Message-ID: <170811.rc861672036@nixpkgs.nixlore.dev>
In-Reply-To: <170811.rc861574048@nixpkgs.nixlore.dev>
References: <170811@nixpkgs.nixlore.dev> <170811.rc861574048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170811#discussion_r861672036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/uhd/default.nix b/pkgs/applications/radio/uhd/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>    # and xxx.yyy.zzz. Hrmpf... style keeps changing
>    version = "4.1.0.5";
>  
> +  outputs = [ "out" "dev" ];

Going to run a nixpkgs-review on this and if that works we are fine.
