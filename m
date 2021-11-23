From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qemu: 6.1.0 -> 6.2.0
Date: Tue, 23 Nov 2021 23:04:11 +0000
Message-ID: <146526.c977255690@nixpkgs.nixlore.dev>
In-Reply-To: <146526@nixpkgs.nixlore.dev>
References: <146526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146526#issuecomment-977255690
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[We should have Meson ≥0.58.2 (with 0.59.2 recommended).](https://git.qemu.org/?p=qemu.git;a=commitdiff;h=654d6b0453aa6eb19af0d75b0f087a97a5776da7)  Otherwise, QEMU will use its own internal Meson, which doesn't have our patches.
