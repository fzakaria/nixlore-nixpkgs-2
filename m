From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Mon, 06 Jun 2022 18:36:18 +0000
Message-ID: <175998.c1147760879@nixpkgs.nixlore.dev>
In-Reply-To: <175998@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#issuecomment-1147760879
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To me it wouldn't make sense that the option of disabling introspection would be available if it broke _everything_, but that may be naive.

I agree that keeping simple would be nice. I don't agree that it aligns with upstream if they provide the option.

Some progress is being made on improving the gir situation! https://github.com/NixOS/nixpkgs/pull/176464

So we may be able to remove the disables in the near future.

Personally I like to be able to cross-compile, even if it reduces functionality a bit. I do try it out from time to time and am aiming to get a full-blown image (with DM) working at some point, just because I like to prove it's possible and to be able to use my own hardware to build the image. But of course it would be nice to have more functionality.

Thanks for keeping the discussion alive btw, it's good that we think about these choices.
