From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: remove dependence on git
Date: Tue, 14 Jun 2022 13:41:26 +0000
Message-ID: <174070.c1155203478@nixpkgs.nixlore.dev>
In-Reply-To: <174070@nixpkgs.nixlore.dev>
References: <174070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174070#issuecomment-1155203478
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm.. Looking at dugite, it seems it only uses the "system" git if a [specific env var is set](https://github.com/desktop/dugite/blob/master/lib/git-environment.ts#L25).  Now I am not sure why adding `git` fixed it either.
