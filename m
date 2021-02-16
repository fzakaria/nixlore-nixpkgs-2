From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shebangs of some perl packages have several duplicates
Date: Tue, 16 Feb 2021 21:08:34 +0000
Message-ID: <113330.c780118921@nixpkgs.nixlore.dev>
In-Reply-To: <113330@nixpkgs.nixlore.dev>
References: <113330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113330#issuecomment-780118921
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xworld21 If you want to investigate, then the shebang is built here
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/perl-modules/generic/builder.sh
the value of PERL5LIB is formed here
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/perl/setup-hook.sh
