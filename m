From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Mon, 27 Mar 2023 18:14:04 +0000
Message-ID: <207758.c1485625686@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1485625686
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made it so flushRuleset is enabled on rulset{,File} being used (plus 23.05 being used so we can backport)

Also made rulesetFile and ruleset non-exclusive (there's no assertion for it and there's no good reason I see for it to be exclusive)

Not sure if I'm over feature-freeze with this pr? Otherwise feel free to merge
