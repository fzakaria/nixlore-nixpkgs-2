From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update Heroic Games Launcher and dependencies
Date: Fri, 18 Aug 2023 06:06:58 +0000
Message-ID: <246288.c1683399850@nixpkgs.nixlore.dev>
In-Reply-To: <246288@nixpkgs.nixlore.dev>
References: <246288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246288#issuecomment-1683399850
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Been running this for a bit with [a somewhat hacky patch to make Steam shortcuts work](https://gitlab.com/K900/nix/-/blob/master/hacks/heroic/non-steam-shortcuts.diff) and [a very hacky patch to disable Discord RPC](https://gitlab.com/K900/nix/-/blob/master/hacks/heroic/kill-discord-rpc.diff) (because it creates messy directories in $HOME for complicated reasons). I think we should definitely include the shortcuts patch and then this should be good to merge.
