From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helix: unable to fetch / build custom tree-sitter grammars
Date: Wed, 29 Mar 2023 14:30:49 +0000
Message-ID: <223732.c1488738394@nixpkgs.nixlore.dev>
In-Reply-To: <223732@nixpkgs.nixlore.dev>
References: <223732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223732#issuecomment-1488738394
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah booh, it's a bit more complicated to test, as the tree-sitter grammars are not normally part of the repo, and only in the release tarballs :thinking: 

We could potentially nixify all that build as well, but it'll be a lot of work. Do you plan to do a new release soon, by any chance? ;-)
