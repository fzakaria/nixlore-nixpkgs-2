From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] noto-fonts-emoji: Work around Hydra silence timeouts on AArch64 by being noisy
Date: Tue, 29 Sep 2020 22:17:31 +0000
Message-ID: <99119.c701022045@nixpkgs.nixlore.dev>
In-Reply-To: <99119@nixpkgs.nixlore.dev>
References: <99119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99119#issuecomment-701022045
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A *better* solution would be to upstream a patch that adds some verbosity if desired.

Though yes, totally a workaround, could stop working at any point, but if it stops working I *think* it'll become a no-op.
