From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] nodejs: Fix setup-hook addNodePath quoting
Date: Fri, 18 Mar 2022 18:15:50 +0000
Message-ID: <164727.c1072670894@nixpkgs.nixlore.dev>
In-Reply-To: <164727@nixpkgs.nixlore.dev>
References: <164727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164727#issuecomment-1072670894
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just general build pressure on hydra. This is 500+ rebuilds pre branch. since there's a staging-next and staging-next-21.11 going on, that's 2000+ rebuilds in total. (trunk, staging-next, x2 for backports)

AFAICT, this has been broken for a while, and not super critical.
