From: "no1melman" <no1melman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: alacritty: startup fails with `Could not create EGL display object`
Date: Mon, 05 Aug 2024 18:44:49 +0000
Message-ID: <122671.c2269687278@nixpkgs.nixlore.dev>
In-Reply-To: <122671@nixpkgs.nixlore.dev>
References: <122671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122671#issuecomment-2269687278
X-GitHub-Login: no1melman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I was tired, I didn't mean "proper", I meant in a home-manager flakes configuration. 

What's confusing me a little is the assignment of `pkgs.writeShellScriptBin` to alacritty - I guess because of everything being an expression, this is sorta simulating a statement, you're not really using alacritty anywhere.

If I understand this correctly, then all it's doing is overriding the way alacritty gets executedto ensure that it's using the LD stuff
