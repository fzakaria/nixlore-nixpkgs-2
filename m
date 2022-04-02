From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Sat, 02 Apr 2022 07:27:25 +0000
Message-ID: <166838.c1086574961@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1086574961
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried setting `--build-host` to the remote machine: that fails with "cannot execute binary file" when trying to run an `x86_64` version of `nix-store` (presumably on the remote `i686` machine).

I can't see a switch or env var for this, but should I be telling `nixos-rebuild` the target architecture?  I had presumed it would interrogate the target host...
