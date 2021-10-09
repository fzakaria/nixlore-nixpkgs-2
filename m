From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheKafka: 2.8.0 -> 2.8.1
Date: Sat, 09 Oct 2021 19:37:36 +0000
Message-ID: <139556.c939351526@nixpkgs.nixlore.dev>
In-Reply-To: <139556@nixpkgs.nixlore.dev>
References: <139556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139556#issuecomment-939351526
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM

> Unfortunately since we just grab a jar for this package, we have no ability to patch the 2.7.1 that we also ship. The same goes for stable, which has 2.4, 2.5 & 2.6, all with no fixes. And I think this issue is a bit too lame to annoy people with `knownVulnerabilities` perhaps?

Sounds reasonable. Going forward I'd prefer we built this from source if not too difficult. Agreed no need to address this here though.
