From: "rickhull" <rickhull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rubyPackages.rmagick fails to install
Date: Fri, 06 May 2022 13:05:51 +0000
Message-ID: <146987.c1119596805@nixpkgs.nixlore.dev>
In-Reply-To: <146987@nixpkgs.nixlore.dev>
References: <146987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146987#issuecomment-1119596805
X-GitHub-Login: rickhull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `extconf.rb:219:in ``': No such file or directory - file (Errno::ENOENT)`

I'd guess the nixpkg `file` is missing from the the `buildInputs`, maybe here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix#L546
