From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "The Stanley Parable" don't start on Steam
Date: Tue, 07 Jul 2020 20:36:16 +0000
Message-ID: <92572.c655118014@nixpkgs.nixlore.dev>
In-Reply-To: <92572@nixpkgs.nixlore.dev>
References: <92572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92572#issuecomment-655118014
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the game 64bit? It looks like it's trying to `LD_PRELOAD` the wrong overlay. There might be some way to force it to use `~/.local/share/ubuntu12_64/gameoverlayrenderer.so` instead.

EDIT: It doesn't look like that's actually the issue: https://wiki.archlinux.org/index.php/Steam/Troubleshooting#Wrong_ELF_class
