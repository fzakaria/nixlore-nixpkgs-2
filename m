From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Sun, 25 Jun 2023 21:05:58 +0000
Message-ID: <239384.c1606261318@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1606261318
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, puzzling. Maybe similar to #233815? The 10.12 Libsystem being brought in somehow?

I don't think the deployment target should matter. If it's older than 11 the symbol should be linked weakly.
