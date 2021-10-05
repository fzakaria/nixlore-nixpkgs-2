From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Thoughts on how to improve Linux kernel maintenance a bit
Date: Tue, 05 Oct 2021 07:15:17 +0000
Message-ID: <140281.c934133078@nixpkgs.nixlore.dev>
In-Reply-To: <140281@nixpkgs.nixlore.dev>
References: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281#issuecomment-934133078
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been switching around Kernel versions on `-stable` a lot lately (because of issues with nouveau, not NixOS specific) and it always worked like a charm.
Given that Xanmod is targeted towards desktop use, where a rollback is just a reboot away I think we are fine with a "no guarantees" approach. The user base on stable seems to be rather small, given that no one noticed the outdated kernel for quite some time.
