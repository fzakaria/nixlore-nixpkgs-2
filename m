From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: wrapper improvements
Date: Tue, 05 Jul 2022 08:10:51 +0000
Message-ID: <144134.c1174752480@nixpkgs.nixlore.dev>
In-Reply-To: <144134@nixpkgs.nixlore.dev>
References: <144134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144134#issuecomment-1174752480
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are plenty of people that want to break purity, whether it's flakes' purity or this wrapper.
I'm sure someone will use the wrapper to provide binaries and enable/disable python/node etc but still have their config separate in `~/.config/neovim`, whether I would recommend it or not :sweat_smile: 

I guess if people are already opting into a wrapped RC then clean would be fine to add `--clean`.
Is it possible for wrappedRC to be disabled in upstream home-manager? In-case someone does `programs.neovim = true` but then wants config in `~/.config/neovim`
