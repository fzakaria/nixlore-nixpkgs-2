From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knightos-scas: fix cross compilation and enable documentation
Date: Wed, 28 Jul 2021 18:03:20 +0000
Message-ID: <131826.c888511098@nixpkgs.nixlore.dev>
In-Reply-To: <131826@nixpkgs.nixlore.dev>
References: <131826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131826#issuecomment-888511098
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM in general, but indeed knightos-z80e is broken on x86. I'm looking into it, but I'll have to build some stuff first due to the zstd brokenness on master.

This PR also enables documentation, might be good to note in the commit message too.
