From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spruce: Fix build to use go_1_17 and teach go-module a trick.
Date: Sat, 05 Feb 2022 05:02:15 +0000
Message-ID: <158201.r873901219@nixpkgs.nixlore.dev>
In-Reply-To: <158201@nixpkgs.nixlore.dev>
References: <158201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158201#pullrequestreview-873901219
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd really rather these sorts of fixes go upstream that we can pull as patches (or better as package update) rather than us adding more "tricks" to `buildGoModule`.

We already have two "tricks" to handle bad vendoring, adding a third to fix a uncommon issue that should be fixed upstream anyway doesn't seem like a good idea.
