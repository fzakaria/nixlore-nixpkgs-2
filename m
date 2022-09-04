From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pomerium: 0.17.1 -> 0.19.0
Date: Sun, 04 Sep 2022 18:59:08 +0000
Message-ID: <187775.c1236396634@nixpkgs.nixlore.dev>
In-Reply-To: <187775@nixpkgs.nixlore.dev>
References: <187775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187775#issuecomment-1236396634
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for taking so long to get around to this ^^;

The hashes for the envoy deps tend to drift as they change dependencies upstream, because making Bazel actually fetch things in a manner that is reproducible (to Nix) is quite hard, using the Bazel builder that we have available in nixpkgs today. At some point I'd like to improve this somehow but my time for that is somewhat limited because it's quite a bit of work (since Bazel can do _so much_ during the fetch phase, etc.)

I'll take a look at envoy.
