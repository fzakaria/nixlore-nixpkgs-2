From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/etc: Replace make-etc.sh with nix and bash
Date: Fri, 23 Jul 2021 03:56:53 +0000
Message-ID: <131102.r713380921@nixpkgs.nixlore.dev>
In-Reply-To: <131102@nixpkgs.nixlore.dev>
References: <131102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131102#pullrequestreview-713380921
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

So bash isn't my lingua france but I poked around a couple of edge cases I could think of and it seems fine. I saw the jq-based version talk about performance but I think this should be safe. Not sure whether escapeShellArgs is specifically problematic.

If you want I can try to come up with a test case for this to avoid future regression.

Reviewed-by: ctheune <ctheune@users.noreply.github.com>
