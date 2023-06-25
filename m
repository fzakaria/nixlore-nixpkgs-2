From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Sun, 25 Jun 2023 21:41:30 +0000
Message-ID: <239384.c1606271567@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1606271567
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, puzzling. Maybe similar to #233815? The 10.12 Libsystem being brought in somehow?

That does kind of seem like what https://github.com/NixOS/nixpkgs/pull/233136 may have caused?

Edit: But that was trying to fix the same error, so probably not the root cause.
