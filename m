From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add encapsulate, attrsets that have overlay-based private attrs in their closure
Date: Wed, 09 Feb 2022 16:12:24 +0000
Message-ID: <158781.c1033932187@nixpkgs.nixlore.dev>
In-Reply-To: <158781@nixpkgs.nixlore.dev>
References: <158781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158781#issuecomment-1033932187
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not trying to do OOP as that would imply creating messages or methods. That'd be a bad idea.
With "objects" I didn't mean any specific kind of object; mathematical objects, heap objects. The OOP object analogy is only partial.
The "objects" are just attrsets where the attr values that share a common attrset in their closures.

I'll avoid that term because its common association only applies partially.
