From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blightmud: 3.5.0 -> 3.6.0
Date: Mon, 21 Feb 2022 17:13:53 +0000
Message-ID: <160120.c1047088444@nixpkgs.nixlore.dev>
In-Reply-To: <160120@nixpkgs.nixlore.dev>
References: <160120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160120#issuecomment-1047088444
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
> blightmud-tts

I'm able to reproduce this result locally. The `blightmud` derivation builds correctly at 3.6.0 but `blightmud-tts` is failing during the Cargo build stage trying to build `speech-dispatcher` v0.12.0 and encountering mismatched type errors. I'll investigate and suggest this PR not be merged until the problem is resolved.
