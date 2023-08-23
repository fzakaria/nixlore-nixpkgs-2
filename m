From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to export drawio diagram using the CLI
Date: Wed, 23 Aug 2023 17:57:42 +0000
Message-ID: <250986.c1690395753@nixpkgs.nixlore.dev>
In-Reply-To: <250986@nixpkgs.nixlore.dev>
References: <250986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250986#issuecomment-1690395753
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't reproduce, I'm afraid. I ran: nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/tarball/a16f7eb -p drawio --run 'drawio -x -f svg -o /tmp/foo.svg ./stack.drawio' And it worked fine.

Me neither, I couldn't reproduce it (I just took your command and changed the input file path). I'm also running sway 🤷.
