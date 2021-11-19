From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 19 Nov 2021 14:47:35 +0000
Message-ID: <122420.c974134259@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974134259
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar yes, NACK from me.  Nixpkgs is not the place to add 11 novel patches porting a feature to a new platform. This needs to go upstream.  As I understand it, upstream is interested, and is [waiting](https://lore.kernel.org/qemu-devel/22395312.jNLmHM9Y7u@silver/) for a new version of the patchset to be sent to them with some changes. cc @willcohen
