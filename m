From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wire desktop bump
Date: Sun, 06 Nov 2022 11:19:32 +0000
Message-ID: <196593.c1304777325@nixpkgs.nixlore.dev>
In-Reply-To: <196593@nixpkgs.nixlore.dev>
References: <196593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196593#issuecomment-1304777325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had @arianvp test this on a non-NixOS chromebook today (with NixGL), and it did work. There must be something odd with my machine, even though I can't pinpoint it.

I'm not sure how to proceed with this. I guess it's fine, considering more people would have complained otherwise (?)

> Maybe you can take on maintainership, then at least you will get pinged and you can take care of the Linux side? 

There's not much I can do, considering this is a binary build, and I run into some crashes on my machine :-/ I also can't easily try if this works with other versions of electron, or if some of the warnings run on startup are patched. Did you have any success in trying to build from source?
