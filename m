From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: remove NIX_AUTO_INSTALL
Date: Tue, 05 Oct 2021 17:54:44 +0000
Message-ID: <140519.c934634662@nixpkgs.nixlore.dev>
In-Reply-To: <140519@nixpkgs.nixlore.dev>
References: <140519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140519#issuecomment-934634662
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I disagree with this "consensus". The ability to install and upgrade packages independently is the whole reason Nix exists in the first place. Declarative package management is nice for advanced users but not appropriate in many cases.

Right, I'm not claiming that "The ability to install and upgrade packages independently" is a foot-gun, but the ways `nix-env` (the implementation, not the concept) interacts with the rest of the system, especially when on NixOS, is tricky and can easily lead to "How do I get out of this hole" type scenarios.

I think the new `nix profile` tool will solve the kind of issue I'm talking about :)
