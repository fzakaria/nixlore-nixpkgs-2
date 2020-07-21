From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ImageExifTool: 11.85 -> 12.00
Date: Tue, 21 Jul 2020 05:57:15 +0000
Message-ID: <93555.rc457854304@nixpkgs.nixlore.dev>
In-Reply-To: <93555.rc457698156@nixpkgs.nixlore.dev>
References: <93555@nixpkgs.nixlore.dev> <93555.rc457698156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93555#discussion_r457854304
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -9867,11 +9867,11 @@ let
>    # TODO: use CPAN version

I think this still applies? It's currently fetched from the exiftool webpage, but could be fetched from CPAN like many other Perl packages. Which makes me wonder (the comment is not clear), why is it not fetched from CPAN?
