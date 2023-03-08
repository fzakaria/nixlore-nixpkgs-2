From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grapejuice can be broken by new wine versions
Date: Wed, 08 Mar 2023 21:51:40 +0000
Message-ID: <220062.c1460924834@nixpkgs.nixlore.dev>
In-Reply-To: <220062@nixpkgs.nixlore.dev>
References: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062#issuecomment-1460924834
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah looks like its our fault https://github.com/NixOS/nixpkgs/blob/82cfa73fbfeb8ca63d2881dc0ea2851f747c3574/pkgs/games/grapejuice/default.nix#L87-L88 which was added in https://github.com/NixOS/nixpkgs/pull/176384

i didn't do the update myself so i don't know why the substitution was added and if its necessary anymore
