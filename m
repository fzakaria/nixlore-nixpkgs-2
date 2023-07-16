From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: inadyn
Date: Sun, 16 Jul 2023 14:55:00 +0000
Message-ID: <242330.c1637113228@nixpkgs.nixlore.dev>
In-Reply-To: <242330@nixpkgs.nixlore.dev>
References: <242330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242330#issuecomment-1637113228
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it does. Looking at [inadyn.conf(5)](https://man.archlinux.org/man/inadyn.conf.5.en), inadyn will only update the ip if changed every `period` seconds and always update it every `forced-update` seconds. I'm not clear on how those options behave in oneshot mode.
