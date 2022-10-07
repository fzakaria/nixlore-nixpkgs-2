From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Fri, 07 Oct 2022 14:27:38 +0000
Message-ID: <194749.c1271670365@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#issuecomment-1271670365
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, it's not like this is the first or the biggest generated file in nixpkgs:

Doesn't mean we should keep adding them.

> Then, after this first commit, it's just going to be small diffs.

Doesn't change that it's still 1MB extra bloat in shallow checkouts.

Why can't it live in an external repo?
