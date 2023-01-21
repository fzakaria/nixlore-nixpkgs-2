From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Sat, 21 Jan 2023 13:02:05 +0000
Message-ID: <211526.c1399247674@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1399247674
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patches should be unconditional, since that makes maintenance considerably easier. In particular, I will know when the patches need to rebase even though I can not test on darwin hardware. This means that we'd have to express the conditionals in the `gpr` files instead. Any patch we can apply unconditionally, we can also get upstream to merge and we'll no longer need to care about that problem.

Another thing is, that it seems to be possible to build `gprbuild` on macOS (I think there are even prebuilt binaries), so maybe something else is wrong?
