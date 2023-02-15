From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Meshroom
Date: Wed, 15 Feb 2023 18:28:15 +0000
Message-ID: <216403.c1431822885@nixpkgs.nixlore.dev>
In-Reply-To: <216403@nixpkgs.nixlore.dev>
References: <216403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216403#issuecomment-1431822885
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak Interesting - most of the broken packages probably boil down to the failed build of `tbb_2021_8` (which is part of the TBB PR #215689). I'm a little surprised it doesn't build, perhaps I did indeed break something while rebasing yesterday.
