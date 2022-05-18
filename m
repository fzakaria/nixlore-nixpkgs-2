From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.16.0 -> 0.23.0
Date: Wed, 18 May 2022 20:50:30 +0000
Message-ID: <157129.c1130533752@nixpkgs.nixlore.dev>
In-Reply-To: <157129@nixpkgs.nixlore.dev>
References: <157129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157129#issuecomment-1130533752
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Included all libraries mentioned in [this file](https://github.com/tinygo-org/go-llvm/blob/master/llvm_config_darwin_llvm13.go). `curses` is just a symlink to `ncurses` in [brew formula](https://github.com/Homebrew/homebrew-core/blob/e2432e3f014ce1632a503985687f83c771bf1fa7/Formula/ncurses.rb#L67) :) I can't test the build but it should.
