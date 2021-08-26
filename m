From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Thu, 26 Aug 2021 21:14:31 +0000
Message-ID: <135340.c906747957@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-906747957
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we can bikeshed a little bit!

> This allows you to search all man pages for a cli flag for example and view what software documents this. Similar to how some distributions provide an online man page viewer, but locally. Same thing for `.info` files.
> 

Well, it looks like a very specialized need. If I remember correctly, it can be done by rewriting/`override`-ing the derivation. I never did it before, to be honest.

On the other hand, if I am not wrong, extracting a single output requires to build all the others. The gains in space and processing cycles occur only if it is already cached.
