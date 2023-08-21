From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: transform into overridable scope and extract generic interface
Date: Mon, 21 Aug 2023 23:33:50 +0000
Message-ID: <250626.c1687198418@nixpkgs.nixlore.dev>
In-Reply-To: <250626@nixpkgs.nixlore.dev>
References: <250626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250626#issuecomment-1687198418
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before jumping into the details, the treewide bit is problematic – better to mark this PR as draft for the time being? I'd rather do a single treewide switch to `buildEnv` before 23.11, basically do only one user visible transition, unless we discover it's not materially feasible. In the meantime I'll do my best to understand what's going on with these splices, see how it plays with the multi-output changes.
