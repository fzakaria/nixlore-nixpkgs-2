From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Tue, 12 Jan 2021 22:10:16 +0000
Message-ID: <109178.c759067863@nixpkgs.nixlore.dev>
In-Reply-To: <109178@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#issuecomment-759067863
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fundamental issue here is that meta fields aren't being required. If we want people to always set a `platform`, we should enforce that it's set. So then if it's already set by a wrapper, people don't have to set it in their own expressions. Of course this is a bigger undertaking, but I think that's the best way we can bring people to set all the fields we expect in the end. So I don't think these single changes are worth it.

P.S.: @SuperSandro2000 Try to only close PR's once an agreement has been reached with the author, otherwise this feels very cold.
