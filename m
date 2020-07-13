From: "lloeki" <lloeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's :ruby is nonfunctional
Date: Mon, 13 Jul 2020 14:20:00 +0000
Message-ID: <91760.c657589362@nixpkgs.nixlore.dev>
In-Reply-To: <91760@nixpkgs.nixlore.dev>
References: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760#issuecomment-657589362
X-GitHub-Login: lloeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries. I don’t really use it, just happened to notice it wasn’t working.

It might be due to GEM_HOME being set and exported in my shell, which makes the closure’s Ruby look for closed over gems being invisible.
