From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: R22 -> R23
Date: Tue, 12 Jan 2021 08:59:44 +0000
Message-ID: <109080.c758510003@nixpkgs.nixlore.dev>
In-Reply-To: <109080@nixpkgs.nixlore.dev>
References: <109080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109080#issuecomment-758510003
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I (webuhu) would encourage to upgrade Erlang default to v23.
But I'm not a good guideline.

There exists this opinion: https://github.com/NixOS/nixpkgs/issues/87738#issuecomment-638362194_
So it's probably time now.

I in my opinion am always for update things fast (& let other things break ;).
But in the case if it will break a lot of packages within `nixpkgs` that's not the way to go...

For external apps if things are not allowed to break the should anyway use pinned nixpkgs or fixed version.
Default should be the version to check if it builds against the latest version - that's my comment.
