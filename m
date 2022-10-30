From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc/rl-2211: document nsncd option
Date: Sun, 30 Oct 2022 02:50:17 +0000
Message-ID: <197986.c1296076722@nixpkgs.nixlore.dev>
In-Reply-To: <197986@nixpkgs.nixlore.dev>
References: <197986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197986#issuecomment-1296076722
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Admittedly, I don't know a lot about nss. But, just so I understand things:

> But when I run any application that resolves the same DNS name in a loop on a clean NixOS system, I observe that DNS packets are not sent on each request, they are only sent after ttl elapses.

Is this not something we want by default, for whatever reason? Why would we want to disobey the TTL (unless the cache is flushed)?

Sorry if this is a really bad question or something 😅
