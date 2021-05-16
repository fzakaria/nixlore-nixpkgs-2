From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/58] haskell: update package set
Date: Sun, 16 May 2021 02:44:22 +0000
Message-ID: <122719.c841757022@nixpkgs.nixlore.dev>
In-Reply-To: <122719@nixpkgs.nixlore.dev>
References: <122719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122719#issuecomment-841757022
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can temporarily just have tests.writers.x86_64-linux and tests.writers.aarch64-linux in there. However we should fix that test at some point since it is actually the haskell writer that fails.

Ah, thanks for the suggestion.  This is exactly what I've done in 1ddd893.

At some point we definitely should try to figure this out and fix this.  Although I also don't have a darwin machine I can test on.
