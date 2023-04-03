From: "doubledup" <doubledup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-ethereum: 1.10.26 -> 1.11.5
Date: Mon, 03 Apr 2023 09:42:42 +0000
Message-ID: <221670.c1494006515@nixpkgs.nixlore.dev>
In-Reply-To: <221670@nixpkgs.nixlore.dev>
References: <221670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221670#issuecomment-1494006515
X-GitHub-Login: doubledup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jakubgs Apologies, I've been away for the last 2 weeks. Happy to switch to `1.11.5`, I'll sort that out today.

> Why not 1.11.4?

I went for `1.11.0` on the assumption that we should have derivations for all versions of a package, but looking at previous PRs it seems this isn't the case. Having all versions of a package available can help limit complexity & risk when upgrading. Though now I see this would significantly increase the workload for updating every package and only benefit very risk-averse users.

If smaller version bumps are needed, is the right way to set up an override similar to the one you've given for `1.11.5`?
