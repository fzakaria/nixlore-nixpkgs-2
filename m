From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nbd: fix nbd-server config section ordering
Date: Mon, 18 Apr 2022 16:29:01 +0000
Message-ID: <169176.c1101545105@nixpkgs.nixlore.dev>
In-Reply-To: <169176@nixpkgs.nixlore.dev>
References: <169176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169176#issuecomment-1101545105
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah.  I meant "fail to start" in the sense of "refuses to start" and "doesn't start".

I've added the assertion to disallow exports named `generic`.
