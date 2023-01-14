From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqitch: 1.1.0 -> 1.3.1
Date: Sat, 14 Jan 2023 11:34:51 +0000
Message-ID: <209174.rc1070253525@nixpkgs.nixlore.dev>
In-Reply-To: <209174.rc1067191271@nixpkgs.nixlore.dev>
References: <209174@nixpkgs.nixlore.dev> <209174.rc1067191271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209174#discussion_r1070253525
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

Hm, I actually wasn't doing what I said/thought I was. I pushed a commit to recycle `pname` and `version` based on this comment.
