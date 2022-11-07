From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.coc-spell-checker: use a node package
Date: Mon, 07 Nov 2022 02:27:31 +0000
Message-ID: <189788.c1305002267@nixpkgs.nixlore.dev>
In-Reply-To: <189788@nixpkgs.nixlore.dev>
References: <189788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189788#issuecomment-1305002267
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, please rebase and give me a ping for a quick merge. Maybe only commit the relevant lines to reduce the amount of noise and risk not another merge conflict?

@SuperSandro2000 thank you so much for helping! I've rebased, regenerated all the node packages and vim plugins, and taken your advice to commit only the necessary lines.

I've run another nixpkgs-review so I believe this PR doesn't introduce any regressions and I've also tested that the coc-spell-checker plugin builds and works
