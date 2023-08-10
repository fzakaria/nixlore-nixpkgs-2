From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Change `types.string` error to a warning instead
Date: Thu, 10 Aug 2023 04:49:41 +0000
Message-ID: <248278.r1571011607@nixpkgs.nixlore.dev>
In-Reply-To: <248278@nixpkgs.nixlore.dev>
References: <248278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248278#pullrequestreview-1571011607
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This works for me, although the warning message is of course not very helpful; I guess it is too technically difficult to get option name information for this?

Maybe it'd be a good idea to leave a comment with the release it can be turned into a hard `throw` by so that it doesn't take another 4 years to get rid of?

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
