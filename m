From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/attrsets: add cartesianProductOfSets function
Date: Wed, 27 Jan 2021 17:41:51 +0000
Message-ID: <110787.c768455480@nixpkgs.nixlore.dev>
In-Reply-To: <110787@nixpkgs.nixlore.dev>
References: <110787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110787#issuecomment-768455480
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tbh I think we can just deprecate `crossLists`. I think it's just an inferior version of this function here, and any usages of `crossLists` can be replaced with a more easily-readable version of this function.
