From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] networking/nftables: add .tables property and disable ruleset flushing by default
Date: Wed, 28 Dec 2022 02:01:09 +0000
Message-ID: <207758.c1366311750@nixpkgs.nixlore.dev>
In-Reply-To: <207758@nixpkgs.nixlore.dev>
References: <207758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207758#issuecomment-1366311750
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about flushRuleset I don't know if it makes sense to have it always off by default. Perhaps the default could be dynamic based on whether or not .tables is being used? Or does that make things even more complicated?
