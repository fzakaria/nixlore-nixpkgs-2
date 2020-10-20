From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LinuxInotify2: add description/license to meta
Date: Tue, 20 Oct 2020 18:40:35 +0000
Message-ID: <101182.rc508755622@nixpkgs.nixlore.dev>
In-Reply-To: <101182.patch.1d8c94333941@nixpkgs.nixlore.dev>
References: <101182@nixpkgs.nixlore.dev> <101182.patch.1d8c94333941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101182#discussion_r508755622
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -11014,8 +11014,10 @@ let
>      };
>      propagatedBuildInputs = [ commonsense ];
>  
> -    meta = with stdenv.lib; {
> -      platforms = platforms.linux;
> +    meta = {
> +      description = "Scalable directory/file change notification for Perl on Linux";
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];

I'm unable to find any reference of a license for this module. Even metacpan says "License: unknown".
