From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.fancontrol: fix test; clean up module
Date: Mon, 17 May 2021 03:41:27 +0000
Message-ID: <122074.c841960856@nixpkgs.nixlore.dev>
In-Reply-To: <122074@nixpkgs.nixlore.dev>
References: <122074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122074#issuecomment-841960856
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, turns out i was just running with a broken fancontrol service...
i'm investigating further
currently i suspect it's lacking access to the `/sys/devices` endpoints it uses to control stuff

*shudders at the discovery this is just bash scripts*
