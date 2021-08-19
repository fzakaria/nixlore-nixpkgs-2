From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v4l2loopback: Fix issue with buildEnv using bin output
Date: Thu, 19 Aug 2021 15:30:42 +0000
Message-ID: <134818.c902012634@nixpkgs.nixlore.dev>
In-Reply-To: <134818@nixpkgs.nixlore.dev>
References: <134818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134818#issuecomment-902012634
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get why this is needed. 
I couldn't figure out why this happens by looking at the [source code](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/buildenv/default.nix).
`out` should already be the default since it's the first output, and it works as expected when interacting with the derivation through the REPL.
