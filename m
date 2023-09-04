From: "vincenzopalazzo" <vincenzopalazzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clightning: 23.05.2 -> 23.08
Date: Mon, 04 Sep 2023 20:24:11 +0000
Message-ID: <253310.r1609934520@nixpkgs.nixlore.dev>
In-Reply-To: <253310@nixpkgs.nixlore.dev>
References: <253310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253310#pullrequestreview-1609934520
X-GitHub-Login: vincenzopalazzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

we need to add the clnrest plugin inside the `postPatch =` because we have some error

With the current code there is the following error at runtime https://github.com/ElementsProject/lightning/issues/6637
