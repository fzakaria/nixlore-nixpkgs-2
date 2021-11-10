From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix `/etc/resolv.conf` reference in FHS env
Date: Wed, 10 Nov 2021 07:51:09 +0000
Message-ID: <145258.c964866485@nixpkgs.nixlore.dev>
In-Reply-To: <145258@nixpkgs.nixlore.dev>
References: <145258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145258#issuecomment-964866485
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>What happens if we ro-bind the target of the symlink? Does that work?

Only as long as the symlink on the host side stays the same. I think what we have here is a reasonable enough approach, but documenting this limitation would be good.
