From: "polykernel" <polykernel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/attrsets: *attrByPath functions optimizations.
Date: Tue, 24 Aug 2021 15:12:46 +0000
Message-ID: <135494.c904730850@nixpkgs.nixlore.dev>
In-Reply-To: <135494@nixpkgs.nixlore.dev>
References: <135494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135494#issuecomment-904730850
X-GitHub-Login: polykernel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I am not sure why gc and env allocations all went up a bit, maybe it has something to do with `let` allocating more thunks(proportional to n)?~~
