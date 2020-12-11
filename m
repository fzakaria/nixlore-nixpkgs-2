From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZnapZend throws internal error when attempting to send snapshots since 20.09
Date: Fri, 11 Dec 2020 14:47:53 +0000
Message-ID: <106662.c743234596@nixpkgs.nixlore.dev>
In-Reply-To: <106662@nixpkgs.nixlore.dev>
References: <106662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106662#issuecomment-743234596
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sounds like an upstream issue. Try using e.g. `znapzend --runonce=datapool` to reproduce the problem without involvement of the NixOS module. If that also causes the issue (which I strongly suspect it should), then this issue should probably be reported (and searched for) in https://github.com/oetiker/znapzend/issues instead
