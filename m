From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Sun, 14 May 2023 13:15:43 +0000
Message-ID: <186484.r1425547919@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#pullrequestreview-1425547919
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is looking much better.  Thanks for your continued work on it!

The main concern I have now is the patches.  You're applying them all conditionally, which is good in the sense that it won't annoy people updating packages, but bad for actually using Nixpkgs with Serenity, because it means packages are likely to bitrot.  It's also not usual Nixpkgs practice to conditionally apply patches like this.

The best way to avoid this tradeoff would be for the patches to go upstream.  What's the status of upstreaming them?
