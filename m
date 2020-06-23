From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages: Fix gtk2hs packages
Date: Tue, 23 Jun 2020 00:41:48 +0000
Message-ID: <91319.c647839502@nixpkgs.nixlore.dev>
In-Reply-To: <91319@nixpkgs.nixlore.dev>
References: <91319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91319#issuecomment-647839502
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn If you send a PR adding yourself as a user, you should be able to use the ofborg commands for compiling packages.  If you add yourself as a trusted user, ofborg will also compile stuff on darwin for you by default.

@GrahamcOfBorg build haskellPackages.glib
@GrahamcOfBorg build haskellPackages.gio
@GrahamcOfBorg build haskellPackages.pango
@GrahamcOfBorg build haskellPackages.gtk3
@GrahamcOfBorg build haskellPackages.gtk
