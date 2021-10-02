From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: Update runtime dependencies
Date: Sat, 02 Oct 2021 16:35:35 +0000
Message-ID: <140270.c932780581@nixpkgs.nixlore.dev>
In-Reply-To: <140270@nixpkgs.nixlore.dev>
References: <140270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140270#issuecomment-932780581
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand why those dependencies are added to `propagatedBuildInputs` (or what `propagatedBuildInputs` even means for compiled applications).

Furthermore, `python2` is *way* beyond its end of life and we generally want to get rid of it. Are the board configurations depending on it really that important? If so, please at least hide it behind a feature flag.
