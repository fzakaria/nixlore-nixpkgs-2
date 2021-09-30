From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nextcloud: add option to set datadir and extensions
Date: Thu, 30 Sep 2021 16:57:15 +0000
Message-ID: <119638.r768094446@nixpkgs.nixlore.dev>
In-Reply-To: <119638@nixpkgs.nixlore.dev>
References: <119638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119638#pullrequestreview-768094446
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @beardhatcode ! That's pretty cool!

We actually have this feature on a [shared infra](https://framagit.org/markas/infrastructure/-/blob/7e65a9050750d5e46c9fc93f1ac9af65821bea49/modules/nextcloud.nix#L9) but we didn't find/take time to upstream it. So, i'm glad you are upstreaming this!

It would be really nice to enrich the Nextcloud NixOS test. I think we could add a simple app (such as the calendar one) and do a basic test to ensure it is working as expected (see [here](https://framagit.org/markas/infrastructure/-/blob/7e65a9050750d5e46c9fc93f1ac9af65821bea49/tests/nextcloud.nix#L172) for instance). Do not hesitate to ping me (lewo on Matrix/IRC) if you need help on that topic.
