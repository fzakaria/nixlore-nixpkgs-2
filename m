From: "dpausp" <dpausp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] discourse: 2.7.7 -> 2.7.8, update plugins
Date: Sat, 25 Sep 2021 22:39:07 +0000
Message-ID: <139201.r763634246@nixpkgs.nixlore.dev>
In-Reply-To: <139201@nixpkgs.nixlore.dev>
References: <139201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139201#pullrequestreview-763634246
X-GitHub-Login: dpausp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The new version of discourse-data-explorer only works with Discourse 2.8 (complains about missing pick-files-button on 2.7). Commit 23287ece952cb45203819e7b470ebc194c58cb13 which is currently in nixpkgs is the last one working with 2.7.
