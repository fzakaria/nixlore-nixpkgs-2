From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argocd-autopilot: init at 0.2.30
Date: Wed, 23 Mar 2022 04:30:46 +0000
Message-ID: <147388.r918171702@nixpkgs.nixlore.dev>
In-Reply-To: <147388@nixpkgs.nixlore.dev>
References: <147388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147388#pullrequestreview-918171702
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @bryanasdev000 made the requested changes

Thanks for the awesome work!

I was going to ask about SHA on macOS but by the tests I've seen that unfortunately they didn't pass :(

That's fine by me, you'll probably have to make the adjustments that @SuperSandro2000 asked for (he will provide much better feedback than mine \o/)

I'd like to resolve the Mac issues, but from what I've researched and talked about, most likely current macOS support (Tier 3) and update issues will likely block this PR if we wait.

Some links about:

- https://github.com/NixOS/nixpkgs/pull/127519
- https://github.com/NixOS/nixpkgs/pull/164320
- https://discourse.nixos.org/t/missing-go-1-17-on-x86-64-darwin/15032/3

NOTE: We may need to use `platforms` to limit the use of this package to Linux only, example: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/jmeter/default.nix#L58 .

Reviewed-by: bryanasdev000 <bryanasdev000@users.noreply.github.com>
