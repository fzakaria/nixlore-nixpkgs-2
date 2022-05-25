From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim with ctrlp plugin unable to read/write temporary files
Date: Wed, 25 May 2022 08:03:46 +0000
Message-ID: <174420.c1136921658@nixpkgs.nixlore.dev>
In-Reply-To: <174420@nixpkgs.nixlore.dev>
References: <174420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174420#issuecomment-1136921658
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this looks deep so you are probably better troubleshooting this on your own. Not sure that's nix related and seems like you already have a clue:

>  ctrlp creates a tmpdir and pipes the output to /tmp/<temp dir>/1 .../2 etc for subsequent invocations. And that file is not being created when run as non-root

otherwise I can recommand fzf-lua / telescope but it's on neovim.
