From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: signal-desktop on darwin
Date: Sat, 08 May 2021 23:28:27 +0000
Message-ID: <122256.r655028276@nixpkgs.nixlore.dev>
In-Reply-To: <122256@nixpkgs.nixlore.dev>
References: <122256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122256#pullrequestreview-655028276
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Exciting! Maybe it would make sense to write the `src` and `version` inside of each derivation instead of inheriting something that changes based on the platform?

It also might make sense to remove `platforms` from the common `meta` then write `meta = meta // { platforms = [ "the-platform-name" ]; }` inside each derivation
