From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A call for Darwin maintainers
Date: Mon, 22 Nov 2021 19:57:21 +0000
Message-ID: <145230.c975869089@nixpkgs.nixlore.dev>
In-Reply-To: <145230@nixpkgs.nixlore.dev>
References: <145230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145230#issuecomment-975869089
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect a lot of darwin failures are because a new package was added, it was marked as unix compatible (based on upstream claim) but the package really never built for darwin.

These are pretty easy to spot. I've fixed a few of them so far. The good news is that the fixes are usually fairly obvious once one knows what to look for. The bad news is that sometimes these fixes must be done upstream.
