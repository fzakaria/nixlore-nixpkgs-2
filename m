From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install: support installing a minimal base, then nixos-enter and complete the full install
Date: Wed, 12 May 2021 21:37:56 +0000
Message-ID: <114182.c840113533@nixpkgs.nixlore.dev>
In-Reply-To: <114182@nixpkgs.nixlore.dev>
References: <114182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114182#issuecomment-840113533
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this *could* use a bit of a small refactor, if you specify a full store path, it skips straight to invoking `nix-env` (without the extra build args) and of course fails.
