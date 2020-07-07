From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "The Stanley Parable" don't start on Steam
Date: Tue, 07 Jul 2020 20:49:40 +0000
Message-ID: <92572.c655126067@nixpkgs.nixlore.dev>
In-Reply-To: <92572@nixpkgs.nixlore.dev>
References: <92572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92572#issuecomment-655126067
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend running it with `LD_DEBUG=libs` or `strace`, it may be failing to dynamically load a library.
