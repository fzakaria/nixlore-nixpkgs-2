From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just.setupHook: init
Date: Sat, 05 Aug 2023 08:48:53 +0000
Message-ID: <247147.c1666444106@nixpkgs.nixlore.dev>
In-Reply-To: <247147@nixpkgs.nixlore.dev>
References: <247147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247147#issuecomment-1666444106
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you think of also having a general `dontUseJust` to turn off all 3?

I'm not sure.  It would be inconsistent with the other setup hooks.  Since only a single package currently would use it, I think it's probably worth waiting until there are more packages using just, and then seeing how common wanting to turn off all three would be.
