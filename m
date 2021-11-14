From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: avoid extra lines in pam files
Date: Sun, 14 Nov 2021 00:16:46 +0000
Message-ID: <145574.c968179768@nixpkgs.nixlore.dev>
In-Reply-To: <145574@nixpkgs.nixlore.dev>
References: <145574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145574#issuecomment-968179768
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would argue that the Nix expression is read more often than the output of the expression. From my point of view, the old code look more appealing to me.

Since there are many more users than developers, I would expect the opposite. But we should definitely work on getting the most appealing code before merging.

That said, this is closer to the approach taken further down in the same file. Consistency would be nice too.
