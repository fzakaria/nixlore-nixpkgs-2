From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Fri, 18 Mar 2022 23:27:54 +0000
Message-ID: <164662.c1072885613@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1072885613
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

factorio no longer evaluates cleanly because it's the *only* derivation in nixpkgs that passes a list. wondering whether that's enough to infer that lists are also rare outside of nixpkgs and keep the original version, the interface in that one was somewhat nicer than having two parameters for the same function but different semantics for the space character of all things :confused:
