From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Nvidia GBM patches for Sway
Date: Wed, 20 Oct 2021 18:39:41 +0000
Message-ID: <142234.c947936574@nixpkgs.nixlore.dev>
In-Reply-To: <142234@nixpkgs.nixlore.dev>
References: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234#issuecomment-947936574
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though Sway guys added some code specifically intended to prevent it launching on Nvidia. I guess once everything gets released we'll need to add a small patch into sway formula to let it working.

Sway doesn't launch if there's a proprietary driver loaded, but there is a flag to accept the lack of official support and launch anyway: `--unsupported-gpu`.
I believe this is there to make sure that users don't send bug reports for unsupported configurations upstream, so I don't think it's right to remove the check in Nixpkgs.
