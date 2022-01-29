From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plausible: 1.4.0 -> 1.4.3
Date: Sat, 29 Jan 2022 21:31:56 +0000
Message-ID: <156731.r867011662@nixpkgs.nixlore.dev>
In-Reply-To: <156731@nixpkgs.nixlore.dev>
References: <156731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156731#pullrequestreview-867011662
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yes looks reasonable to me as well.

I think my plan to disable all of the distributed-Erlang features is the best way forward eventually, because according to upstream Plausible, it doesn't use any of these; but that's for the other PR to eventually do.

Tests pass, merging.

Reviewed-by: nh2 <nh2@users.noreply.github.com>
