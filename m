From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Fri, 07 Mar 2025 21:22:44 +0000
Message-ID: <224474.c2707486079@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-2707486079
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> patsh should be able to handle this, though it wouldn't work for `gitMinimal` because patsh depends on it through `rustPlatform.importCargoLock`

@figsoda The last time I tried `patsh`, it doesn't work for commands after pipes (`|`).
