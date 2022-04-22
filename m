From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1-init: Set host id for ZFS
Date: Fri, 22 Apr 2022 19:27:41 +0000
Message-ID: <168965.c1106797006@nixpkgs.nixlore.dev>
In-Reply-To: <168965@nixpkgs.nixlore.dev>
References: <168965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168965#issuecomment-1106797006
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, so as long as we have both stage-1 boot alternatives, we need both pieces of code (the one added in this PR and the one I linked above)?

We might be able to deduplicate the `setHostId` method, but it'll still need to be threaded through to both stage-1 boots.

It seems like the duplication of `setHostId` predates this though, I wonder why.
