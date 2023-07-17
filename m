From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libnm: init, libproxy: use libnm instead of full networkmanager
Date: Mon, 17 Jul 2023 21:33:36 +0000
Message-ID: <241762.c1638916849@nixpkgs.nixlore.dev>
In-Reply-To: <241762@nixpkgs.nixlore.dev>
References: <241762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241762#issuecomment-1638916849
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this makes sense in theory but for Nix, we probably care about build closure, so it will likely need more work.
> 
> this is only about runtime closure.

Right. But I am questioning whether this change, which adds a lot of complexity to the expression, has any use case as is. Because I believe that Nix cares about build time closure of its dependencies. Please correct me if I am mistaken.
