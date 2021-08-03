From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.SQLTranslator: fix some scripts issues
Date: Tue, 03 Aug 2021 16:02:36 +0000
Message-ID: <131414.rc681899130@nixpkgs.nixlore.dev>
In-Reply-To: <131414.rc681885241@nixpkgs.nixlore.dev>
References: <131414@nixpkgs.nixlore.dev> <131414.rc681885241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131414#discussion_r681899130
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -18805,8 +18805,15 @@ let
>        url = "mirror://cpan/authors/id/I/IL/ILMARI/SQL-Translator-1.62.tar.gz";
>        sha256 = "096fq62iphmxgcfcayg4i0wf09y1rl1ar6hrcxfqsbrsmkwlzk8a";
>      };
> +    nativeBuildInputs = [ shortenPerlShebang ];

Thanks, this works; Amended!
