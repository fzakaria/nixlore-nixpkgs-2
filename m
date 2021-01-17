From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: add no-channel check
Date: Sun, 17 Jan 2021 08:12:45 +0000
Message-ID: <109543.c761752408@nixpkgs.nixlore.dev>
In-Reply-To: <109543@nixpkgs.nixlore.dev>
References: <109543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109543#issuecomment-761752408
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [NixOS/ofborg#546](https://github.com/NixOS/ofborg/pull/546) does similar to this with `ofborg` but I think this is better as we can "require" it which isn't possible with the `ofborg` check.
> 
> Being able to "require" `ofborg` checks has been mentioned previously but AFAIK there hasn't been anything since [#87853 (comment)](https://github.com/NixOS/nixpkgs/pull/87853#issuecomment-632677285).

I think the major concern there was that if ofborg would be not available the whole nixpkgs development would break. There are probably less concerns with github actions as there is a dedicated team with pager duty.
