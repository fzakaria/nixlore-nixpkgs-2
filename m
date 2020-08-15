From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: make mount have the +s bit.
Date: Sat, 15 Aug 2020 00:02:23 +0000
Message-ID: <95444.c674316199@nixpkgs.nixlore.dev>
In-Reply-To: <95444@nixpkgs.nixlore.dev>
References: <95444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95444#issuecomment-674316199
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, there was some previous discussion on this at #9848.  I still support doing this, it would be useful, maybe behind a option for those that don't want setuid, and/or a warning if `user` or `users` is used and mount isn't setuid.  As far as I know, there was no follow-up from that issue.
