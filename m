From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitscheme: use texinfo6
Date: Wed, 10 May 2023 12:05:22 +0000
Message-ID: <230642.c1542086835@nixpkgs.nixlore.dev>
In-Reply-To: <230642@nixpkgs.nixlore.dev>
References: <230642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230642#issuecomment-1542086835
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But now it also fails here:

       > texi2any --html --no-split ffi.texinfo
       > rm -rf /nix/store/cyj1fxz3a6ja8p9p85w4ah2v1x7mmnwr-mit-scheme-11.2/share/doc/mit-scheme/mit-scheme-ffi
       > /nix/store/ywi6kzrk88zl22jvazdnlfaf9rqrj2aq-bash-5.2-p15/bin/bash ../mkinstalldirs /nix/store/cyj1fxz3a6ja8p9p85w4ah2v1x7mmnwr-mit-scheme-11.2/share/doc/mit-scheme/mit-scheme-ffi
       > mkdir /nix/store/cyj1fxz3a6ja8p9p85w4ah2v1x7mmnwr-mit-scheme-11.2/share/doc/mit-scheme/mit-scheme-ffi
       > /nix/store/d84qma7wrfpisv8xf49ank26xlcksjjv-coreutils-9.1/bin/install -c --preserve-timestamps -m 644 mit-scheme-ffi/* /nix/store/cyj1fxz3a6ja8p9p85w4ah2v1x7mmnwr-mit-scheme-11.2/share/doc/mit-scheme/mit-scheme-ffi/.
       > /nix/store/d84qma7wrfpisv8xf49ank26xlcksjjv-coreutils-9.1/bin/install: cannot stat 'mit-scheme-ffi/*': No such file or directory
       > make[1]: *** [../make-common:159: install-html] Error 1
       > make[1]: Leaving directory '/build/mit-scheme-11.2/doc/ffi'
       > make: *** [Makefile:129: install-html] Error 1
