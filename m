From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] NixOS/evalModules legacy cleanup
Date: Tue, 19 Sep 2023 00:03:02 +0000
Message-ID: <148315.c1724641350@nixpkgs.nixlore.dev>
In-Reply-To: <148315@nixpkgs.nixlore.dev>
References: <148315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148315#issuecomment-1724641350
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth @infinisil There is one location remaining in nixpkgs that sets these deprecated `args` and `check`:

https://github.com/NixOS/nixpkgs/blob/0ed41137b76534003507b55dfe214ae56c30e021/lib/modules.nix#L1073-L1074

Could/should this be rewritten?
