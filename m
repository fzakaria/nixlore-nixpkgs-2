From: "rene-tobner" <rene-tobner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell into default.nix: 'with import <nixpkgs> {};' ignored, but the same given on cmdline worked
Date: Mon, 09 May 2022 07:56:14 +0000
Message-ID: <172061.c1120767354@nixpkgs.nixlore.dev>
In-Reply-To: <172061@nixpkgs.nixlore.dev>
References: <172061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172061#issuecomment-1120767354
X-GitHub-Login: rene-tobner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is: I'm pretty sure, the other day my default.nix was working without trouble VS. you basically saying it's impossible to run my default.nix without callPackage ?!

Need some more time to digest your post, though.

By the way, my default.nix is the one in nixpkgs from spectrwm, with-statement added on top of it. And, I know I build it from source nix-shelling into the project, asaid default.nix. I can show the executable with nix-store-paths in it ...
