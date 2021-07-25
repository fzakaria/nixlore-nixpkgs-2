From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libelf: fix build on NetBSD
Date: Sun, 25 Jul 2021 10:57:02 +0000
Message-ID: <126076.c886183345@nixpkgs.nixlore.dev>
In-Reply-To: <126076@nixpkgs.nixlore.dev>
References: <126076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126076#issuecomment-886183345
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, on Darwin it fails with an infinite recursion, so let's focus on just NetBSD.  But anybody who was motivated to fix it on Darwin in future could use this approach if they wanted to figure out how to break that dependency cycle.
