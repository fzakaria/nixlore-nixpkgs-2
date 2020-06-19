From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot access :FZF from within neovim anymore
Date: Fri, 19 Jun 2020 20:28:10 +0000
Message-ID: <90715.c646848845@nixpkgs.nixlore.dev>
In-Reply-To: <90715@nixpkgs.nixlore.dev>
References: <90715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90715#issuecomment-646848845
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can reproduce this on latest `nixos-unstable`. Temporary fix is to add `fzfWrapper` to `pluginDictionaries`, but not really sure why (IIRC this has been fixed in the past).

In case I have time to, I can take a look soon.
