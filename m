From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Fri, 10 Mar 2023 18:07:19 +0000
Message-ID: <219931.c1464184364@nixpkgs.nixlore.dev>
In-Reply-To: <219931@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#issuecomment-1464184364
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the rebuild on linux is kind of hefty.

Depends on what kind of package those are.

I had a quick look and at first glance, no "big" packages I know of seem to be affected. The biggest ones are probably the python TF packages.

Given that it's just 500 packages/platform (none of which seem particularly large to me), I don't think this needs to go through staging.
