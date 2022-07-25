From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass*: build with Go with CL417615
Date: Mon, 25 Jul 2022 06:51:58 +0000
Message-ID: <182784.c1193651940@nixpkgs.nixlore.dev>
In-Reply-To: <182784@nixpkgs.nixlore.dev>
References: <182784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182784#issuecomment-1193651940
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't agree with merging this but I assume you will merge it anyway.

No :-D The main idea here is to unbreak the `gopass` attribute. We can use 1.18.4, but applying the backport queued for 1.18.5. That's probably still less obstrusive than a big rebuild due to applying it for all of go 1.18.4.

I'll update the PR.
