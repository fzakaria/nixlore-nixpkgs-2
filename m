From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Tue, 26 Nov 2024 10:50:50 +0000
Message-ID: <209794.c2500287682@nixpkgs.nixlore.dev>
In-Reply-To: <209794@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#issuecomment-2500287682
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I have also tried to build it from source and I gave up. I can't even build it outside a derivation by running the provided build scripts. And even if we could build it: I bet that macOS will complain because it is not signed.

I've never had anything to do with macOS packaging under Nix, but when I grep for `undmg` in the nixpkgs, I find many macOS apps that could actually be built from source, but are simply unpacked as binary packages and I would also suspect that the signatures are a reason for this, but I'm not sure.

Anyway, if all the other apps are allowed to exist as binary packages, this one should be able to as well, so let's just go with the binary package.
