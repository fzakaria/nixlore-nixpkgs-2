From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: FB_SIMPLE
Date: Sun, 17 Oct 2021 21:56:52 +0000
Message-ID: <142015.c945201553@nixpkgs.nixlore.dev>
In-Reply-To: <142015@nixpkgs.nixlore.dev>
References: <142015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142015#issuecomment-945201553
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be an issue:

 - https://github.com/NixOS/nixpkgs/blob/e90bc337f0151c52c14a0f8d7c25e8c95d35bd9e/nixos/modules/profiles/all-hardware.nix#L62-L63

We'll need to apply this only for older than 5.14 kernels.
