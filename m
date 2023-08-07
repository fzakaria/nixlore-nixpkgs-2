From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime-music
Date: Mon, 07 Aug 2023 16:07:50 +0000
Message-ID: <247715.c1668162734@nixpkgs.nixlore.dev>
In-Reply-To: <247715@nixpkgs.nixlore.dev>
References: <247715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247715#issuecomment-1668162734
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/jaseg/python-mpv/commit/d34b6252f7c3a02e9bcde8f690c0c8e941ef898d is probably why it is failing now. I think https://github.com/sublime-music/sublime-music/commit/f477659d24e372ed6654501deebad91ae4b0b51c should fix it upstream in Sublime Music.
