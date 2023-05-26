From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrosimple: 2.7.0 -> 2.8.0
Date: Fri, 26 May 2023 14:25:45 +0000
Message-ID: <233994.c1564477748@nixpkgs.nixlore.dev>
In-Reply-To: <233994@nixpkgs.nixlore.dev>
References: <233994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233994#issuecomment-1564477748
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read those posts, and I think I also saw something from Tweag around Nickel and the complexity of dealing with `with`.

However I've not seen much if any usage of these patterns in any other parts of nixpkgs and chose to go with what was widely present in the repository instead.

If there's consensus that this is harmful, I imagine a treewide refactoring could take place.

In the end I'm indifferent, since I don't think I understand the subtleties enough to have a strong opinion at this time.
