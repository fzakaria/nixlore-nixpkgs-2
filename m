From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Mon, 25 Sep 2023 01:42:38 +0000
Message-ID: <257158.c1732777011@nixpkgs.nixlore.dev>
In-Reply-To: <257158@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#issuecomment-1732777011
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im worried about having multiple bintools in an environment because AFAIK there hasn't been a case like that before and so all the setup assume one bintools which contains all the utils.

I don't understand the details here, but ...

> I think we should start by having a explicit `mold-wrapped` and leaving mold unwrapped

... that's good enough for me. Better than copy&pasting some script between my flakes, and a simple solution for affected users, I guess.
