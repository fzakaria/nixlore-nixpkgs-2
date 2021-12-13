From: "nuxeh" <nuxeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] url-bot-rs: init at 0.3.1; nixos/url-bot-rs: init
Date: Mon, 13 Dec 2021 19:00:52 +0000
Message-ID: <105315.c992776133@nixpkgs.nixlore.dev>
In-Reply-To: <105315@nixpkgs.nixlore.dev>
References: <105315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105315#issuecomment-992776133
X-GitHub-Login: nuxeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt i'm sure i have come across it many times, although the only one i can think of off the top of my head is nginx, for example. However I'm sure all of the cases I have seen are "old school" nix modules.

Since url-bot-rs natively supports multiple connections with the same binary, it seems wasteful to spawn multiple copies, also in containers, to me.

However, another way to sidestep this would be for url-bot-rs to accept a single config containing multiple networks, in a future release. I'd be quite happy to do that, it seems like a simpler option overall, and it would be better to get this merged sooner rather than later!
