From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fclones: 0.18.1 -> 0.19.0
Date: Fri, 01 Apr 2022 03:36:41 +0000
Message-ID: <166738.c1085381903@nixpkgs.nixlore.dev>
In-Reply-To: <166738@nixpkgs.nixlore.dev>
References: <166738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166738#issuecomment-1085381903
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The build may fail on aarch64-linux with the rust compiler claiming it cannot compile a doctest. Since the same doctest compiles on other architectures, I believe this is something wrong with the rust compiler on aarch64-linux and nothing to do with fclones.

I have access to an aarch64 machine, I'll investigate it.

> 
> @msfjarvis for visibility (are you getting automatic notifications as a maintainer?)

I get notified when ofborg requests my review which it doesn't seem to have done for this PR.
