From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add ensureUsers option
Date: Thu, 10 Aug 2023 20:14:51 +0000
Message-ID: <248334.r1572660636@nixpkgs.nixlore.dev>
In-Reply-To: <248334@nixpkgs.nixlore.dev>
References: <248334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248334#pullrequestreview-1572660636
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Very strong :-1: 

As pointed out by @bjornfor this is not declarative at all - except for dumping some state somewhere and as a result this strictly contradicts with what you can expect from NixOS in general. Granted, there are many other cases, but usually it was some necessary evil (e.g. you need to provide root credentials to set up Nextcloud initially), but in that case, there's no good reason!
