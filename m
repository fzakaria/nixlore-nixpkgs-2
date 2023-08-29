From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Automatically updated nixos channel pins
Date: Tue, 29 Aug 2023 00:56:11 +0000
Message-ID: <252057.c1696617329@nixpkgs.nixlore.dev>
In-Reply-To: <252057@nixpkgs.nixlore.dev>
References: <252057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252057#issuecomment-1696617329
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

👎 on these kinds of automated commits which duplicate work (in this case channels) for not much benefit and clutter the history.

Will the program really be updated so often after the initial changes that this change is warranted?

> While CI could just fetch from the unstable channel directly, this would make CI impure, giving potentially different results at different times for the same revision since the channel could be updated at any time.

To me using the channels sounds OK.
IIRC ofborg merges the PR to the target branch so this wouldn't be any worse (instead it would be better).
