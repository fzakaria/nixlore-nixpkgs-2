From: "leotaku" <leotaku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netdata: cloud streaming support
Date: Thu, 22 Apr 2021 18:13:11 +0000
Message-ID: <91549.c825075969@nixpkgs.nixlore.dev>
In-Reply-To: <91549@nixpkgs.nixlore.dev>
References: <91549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91549#issuecomment-825075969
X-GitHub-Login: leotaku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wmertens The newest major release of Netdata (1.30.0) includes a cloud link implementation without the need for vendored dependencies. Unfortunately, it is not currently in a reliable state because of a bug in the custom HTTPS implementation. The [relevant fix](https://github.com/netdata/netdata/pull/10805) has already been merged into Netdata master and will be included in the next release. I plan to make a PR that enables cloud support as soon as that release is available.
