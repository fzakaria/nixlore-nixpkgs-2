From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpatch2: init
Date: Thu, 21 Jul 2022 13:49:40 +0000
Message-ID: <182250.c1191510821@nixpkgs.nixlore.dev>
In-Reply-To: <182250@nixpkgs.nixlore.dev>
References: <182250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182250#issuecomment-1191510821
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In principle I like the approach. Before merging, we perhaps should think if there's some other potentially hash-changing... change that we might want to have as well.

https://github.com/NixOS/nixpkgs/issues/48567 is the only issue I've found, but can be largely resolved by hashing parameters into a `name` prefix or suffix. That's not a _content_ hash changing operation though, so there's no benefit in bundling that one.
