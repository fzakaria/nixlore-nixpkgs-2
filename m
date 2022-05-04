From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave: 1.38.109 -> 1.38.111
Date: Wed, 04 May 2022 18:42:51 +0000
Message-ID: <171472.c1117680470@nixpkgs.nixlore.dev>
In-Reply-To: <171472@nixpkgs.nixlore.dev>
References: <171472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171472#issuecomment-1117680470
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jaen The best thing you could do is make your PR do *just* the libGL thing in a single self-contained commit. It allows us to merge either change independently in any order since they are orthogonal. It requires a bit of git-fu on your part but that's inevitable in this space.
