From: "xla" <xla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Wed, 02 Dec 2020 16:50:12 +0000
Message-ID: <105674.c737356727@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-737356727
X-GitHub-Login: xla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * the git helper can't publish to the network without the UI running at the moment anyway,

Hej, to clarify: The local state radicle maintains has a certain layout and shape, so whenever you do any git operation on it, it needs some translation which `git-remote-rad` takes care of. This is independent of publishing to the network which is done by the long-running application process. So the app is disseminating data on the network, the remote helper allows git operations on custom rad remotes.

Let me know if there are other questions about its internals.
