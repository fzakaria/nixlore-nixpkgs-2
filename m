From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] [20.09] Staging
Date: Tue, 09 Feb 2021 15:27:05 +0000
Message-ID: <112373.c776022449@nixpkgs.nixlore.dev>
In-Reply-To: <112373@nixpkgs.nixlore.dev>
References: <112373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112373#issuecomment-776022449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that really a change that should be ported back to stable?

Probably not, but reverting the package several times with small changes in between doesn't make for backporting the package easy.

personally, I think fixing the failing builds will be less effort. However, out-of-tree code might break, so it might be best to prune the multiple outputs.
