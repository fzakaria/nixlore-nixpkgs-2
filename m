From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add ldflag for treesitter plugins requiring libstdc++
Date: Wed, 26 Jan 2022 16:39:02 +0000
Message-ID: <155688.c1022379206@nixpkgs.nixlore.dev>
In-Reply-To: <155688@nixpkgs.nixlore.dev>
References: <155688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155688#issuecomment-1022379206
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin builds don't get kicked off for ofborg normally, unless you're added to a trusted user list (this may have changed). But the reasoning was that darwin builds can't be properly sandboxed.
> 
> Example PR with x86_64-linux, x86_64-darwin, and aarch64-linux are kicked off: #156836

Thank you for clarifying. Makes sense how you put it.
I was naively thinking that the given darwin infrastructure could have been used in an automatic way already, which was the reasoning behind my comment.

Given your explanation and example I see we aren't there yet, unfortunately.
