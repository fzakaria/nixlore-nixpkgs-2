From: "cyntheticfox" <cyntheticfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.attrsets: Add genAttrs'
Date: Fri, 06 Jan 2023 22:35:01 +0000
Message-ID: <209376.c1374211582@nixpkgs.nixlore.dev>
In-Reply-To: <209376@nixpkgs.nixlore.dev>
References: <209376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209376#issuecomment-1374211582
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I always did find "`genAttrs`" to be a rather vague name... I think `mapListToAttrs` would be much clearer.

Would it then be best to rename the existing `genAttrs` function to such and this additional function to `mapListToAttrs'`, since this is a variant of the former?

EDIT: Actually, could even be a good idea to leave the existing `genAttrs` function and mark it as deprecated or alias it to some form of swapped `mapListToAttrs` function, so as to prevent breakage while introducing a better interface.

EDIT 2: `lib.trivial.flip` is the "swap" function I was thinking of
