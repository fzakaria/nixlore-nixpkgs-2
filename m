From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: 2.7.2 -> 2.10.4 (stable) + 2.9.0-4.0.dev -> 2.12.0-223.0.dev (dev)
Date: Tue, 29 Dec 2020 03:20:00 +0000
Message-ID: <96174.c751932200@nixpkgs.nixlore.dev>
In-Reply-To: <96174@nixpkgs.nixlore.dev>
References: <96174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96174#issuecomment-751932200
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, it looks like this conflicts with #105109, though I think that won't be too hard to fix. However, it also conflicts with #105311, which might be a neater solution here. I like what #105311 is going for, but it's going to require some adjustment for derivations that call dart/default.nix. What do you think?
