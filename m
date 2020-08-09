From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT from nixos-unstable fails to build on aarch64-linux (Nix-on-Droid)
Date: Sun, 09 Aug 2020 18:37:58 +0000
Message-ID: <94993.c671086608@nixpkgs.nixlore.dev>
In-Reply-To: <94993@nixpkgs.nixlore.dev>
References: <94993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94993#issuecomment-671086608
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@t184256 Thanks a lot!

BTW, I started installing ROOT from channel `nixos-20.03` 90 minutes ago. As the binary cache for `root` is currently not available, it started compiling on my device. It has currently done 53% of the work, and is still running.

There might be some problem in the `root` package in the `nixos-unstable` channel that stops it from compiling.

Update: The one from nixos-20.03 is built successfully after six hours.
