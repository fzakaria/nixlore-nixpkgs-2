From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckstation: init at unstable-2020-12-28
Date: Tue, 29 Dec 2020 13:47:30 +0000
Message-ID: <107878.c752080378@nixpkgs.nixlore.dev>
In-Reply-To: <107878@nixpkgs.nixlore.dev>
References: <107878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107878#issuecomment-752080378
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nativefiledialog` also support `gtk3`, but that's not the one packaged with the program. Also, it is only used with the `SDL` interface.

It may be trivial to split the outputs for the sdl and qt binaries, this way `gtk2` will be pulled only for the `SDL` interface.
