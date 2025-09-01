From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Mon, 01 Sep 2025 21:41:11 +0000
Message-ID: <206467.c3243290162@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-3243290162
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this issue some more and wonder, would it be enough if we could somehow make "upstream" support 2 namespaces: one for declarative setup and one for imperative setup? With some validation to make sure the 2 namespaces are disjoint. This should lead to no surprising issue, as far as I can see.
