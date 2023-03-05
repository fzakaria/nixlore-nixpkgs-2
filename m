From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nftables: add checkRuleset option
Date: Sun, 05 Mar 2023 15:04:02 +0000
Message-ID: <216531.c1455116685@nixpkgs.nixlore.dev>
In-Reply-To: <216531@nixpkgs.nixlore.dev>
References: <216531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216531#issuecomment-1455116685
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the added checks, this is certainly helpful!

Some options such as `CONFIG_NFT_COUNTER=y` are removed in this PR. 
Is there a reason to remove these configs? I use counters in my ruleset which ultimately fails on these checks, is there a way to use counters and have these checks enabled?
