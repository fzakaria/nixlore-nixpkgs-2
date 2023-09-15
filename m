From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riemann_c_client: Optional TLS support & other changes
Date: Fri, 15 Sep 2023 22:41:27 +0000
Message-ID: <243131.c1721968914@nixpkgs.nixlore.dev>
In-Reply-To: <243131@nixpkgs.nixlore.dev>
References: <243131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243131#issuecomment-1721968914
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unit tests are very much welcome. Integration testing with the server on the other hand is better relegated to a `passthru.tests` test, if included at all, and isn't something we spend too much time on. 

I'd say include the json dep. :)

EDIT: i just noticed you reverted the version bump. Any specific reason?
