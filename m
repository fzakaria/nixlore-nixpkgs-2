From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: more defaultText for options
Date: Wed, 08 Dec 2021 20:20:05 +0000
Message-ID: <148785.r826913673@nixpkgs.nixlore.dev>
In-Reply-To: <148785@nixpkgs.nixlore.dev>
References: <148785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148785#pullrequestreview-826913673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding not knowing how to show an option path for submodule options, I've wanted this myself before too. It's very nicely possible with this change (unfortunately reverted for now from the PR it's contained in): https://github.com/NixOS/nixpkgs/pull/97023/commits/1e6a84b7af71f579f2467619f504d1cfe43bb3e9.

Do you think you could use a patch like this to simplify many of these changes?

Also an additional correctness benefit of this is that such an approach will also show the correct nested option path if you use all of NixOS as a submodule (e.g. as I'm doing in https://github.com/Infinisil/nixus).
