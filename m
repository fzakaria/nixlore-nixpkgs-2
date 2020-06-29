From: "jahkeup" <jahkeup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia fails to build on unstable
Date: Mon, 29 Jun 2020 16:56:27 +0000
Message-ID: <90459.c651242026@nixpkgs.nixlore.dev>
In-Reply-To: <90459@nixpkgs.nixlore.dev>
References: <90459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90459#issuecomment-651242026
X-GitHub-Login: jahkeup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the backport for 20.03 looks merged but updating nix-channel was not enough for me, I might have missed something...

The latest commit for `nixos-20.03` looks like its older than the backport's, I suspect we're waiting on builds and a merge to the release branch. You can see the merged commits on the branch here:

https://github.com/NixOS/nixpkgs-channels/commits/nixos-20.03
