From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] soundux: init at 0.2.7
Date: Sun, 17 Apr 2022 18:30:47 +0000
Message-ID: <160181.r943975571@nixpkgs.nixlore.dev>
In-Reply-To: <160181@nixpkgs.nixlore.dev>
References: <160181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160181#pullrequestreview-943975571
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

@Slabity What was your fix? as far as I can tell what you posted is just, exactly my package https://github.com/NixOS/nixpkgs/commit/4943cd25b5c76a7d376d46166bfe97f34a1cad9d but with the maintainer field removed.

The reason the original PR wasn't merged was because the libraries used needed to be devendored, you'll have to do that as well if you want this merged.

In it's current form this is 99% my work anyways though lol, and most of the things commented on previously were already covered by the final version in the aforementiond PR (https://github.com/NixOS/nixpkgs/pull/129571)

I applaud you for picking up the mantle and don't at all mind. But you should be careful about these things in the future since it's important that you actually hold legal copyright over the work you try to commit. (And the line for how much you can copy, and how complex that can be is generally fairly poorly defined)
