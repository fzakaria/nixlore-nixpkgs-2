From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqitch: 1.1.0 -> 1.3.1
Date: Fri, 13 Jan 2023 14:32:52 +0000
Message-ID: <209174.rc1069530297@nixpkgs.nixlore.dev>
In-Reply-To: <209174.rc1067191271@nixpkgs.nixlore.dev>
References: <209174@nixpkgs.nixlore.dev> <209174.rc1067191271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209174#discussion_r1069530297
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -915,11 +915,11 @@ let
> [...]
>    AppSqitch = buildPerlModule {
> -    version = "1.1.0";
> +    version = "1.3.1";
>      pname = "App-Sqitch";
>      src = fetchurl {
> -      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.1.0.tar.gz";
> -      hash = "sha256-7hRs111jAIN+bKVZuwveJH1CEjyWssXUsoAPONPj0as=";
> +      url = "mirror://cpan/authors/id/D/DW/DWHEELER/App-Sqitch-v1.3.1.tar.gz";

Yeah, I think that pattern in `perl-packages.nix` isn't so good. So, I'm trying to spread some improvement. But, if it's not recommended for some reason that I didn't consider then I'm happy to edit.
