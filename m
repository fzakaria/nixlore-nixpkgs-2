From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evince: add withGnome option (defaults to true on Linux)
Date: Thu, 17 Mar 2022 06:58:42 +0000
Message-ID: <164156.c1070384547@nixpkgs.nixlore.dev>
In-Reply-To: <164156@nixpkgs.nixlore.dev>
References: <164156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164156#issuecomment-1070384547
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: when I wrote the comment below I thought I was replying in [my other gnome PR, which adds dbusSupport](https://github.com/NixOS/nixpkgs/pull/164157).

> @a-m-joseph what's the change in closure size ?

~~By default no change, since `dbusSupport` is on-by-default.~~  Sorry, I was thinking about `dbusSupport`.  For `!withGnome` the closure size goes from 487.4M to 486.1M -- less than 0.3%.  So, disk space is not the motivation here.
