From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] execline: 2.8.2.0 -> 2.8.3.0
Date: Thu, 30 Jun 2022 04:40:21 +0000
Message-ID: <168341.c1170754392@nixpkgs.nixlore.dev>
In-Reply-To: <168341@nixpkgs.nixlore.dev>
References: <168341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168341#issuecomment-1170754392
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm updating execline right now and execline/execline-man-pages' versions currently mismatch. execline-man-pages is currently at 2.9.0.0.1, but execline is at 2.9.0.1, and the changes done to execline do indeed involve a (very small) change in usage that would need to be propagated to execline-man-pages. https://github.com/skarnet/execline/commit/28b89edabbd5ee76147a4aa2ccef94ab60d28c0d

While I do find this coupling of the packages nice (and I used to fight with Laurent a little on having official manpages be created, which he strongly opposes doing for a variety of reasons), I'm don't really think this is a good idea if they're being released separately...
