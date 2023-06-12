From: "eliasnaur" <eliasnaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-corelibs: set NIX_COREFOUNDATION_RPATH in a hook
Date: Mon, 12 Jun 2023 23:39:48 +0000
Message-ID: <234861.c1588252159@nixpkgs.nixlore.dev>
In-Reply-To: <234861@nixpkgs.nixlore.dev>
References: <234861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234861#issuecomment-1588252159
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I can confirm that this was the final piece of the puzzle in my quest towards bit-for-bit reproducibility: my project now builds the exact same bits across all 4 combinations of Linux/macOS and x86_64/M1.
