From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] gst_all_1: fix cross
Date: Wed, 19 Apr 2023 11:31:23 +0000
Message-ID: <226958.r1391857733@nixpkgs.nixlore.dev>
In-Reply-To: <226958@nixpkgs.nixlore.dev>
References: <226958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226958#pullrequestreview-1391857733
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oof, I don't have 3 LLVM cross builds in me this morning. The change looks fine and it does eval fine, so it fixes it for you then it looks good to me. Thank you for catching that!

Side-note, but I'll probably change all of the manual `if...then...else` meson options to `lib.mesonEnable` like for `bluezSupport` too in some follow-up later on when I do more cleanup on these derivations

Also I had to open #227047 for more hotdoc-related nonsense too (yay...)

Reviewed-by: lilyinstarlight <lilyinstarlight@users.noreply.github.com>
