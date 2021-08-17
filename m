From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nats-server: 2.2.1 -> 2.3.4
Date: Tue, 17 Aug 2021 17:54:05 +0000
Message-ID: <134177.c900511303@nixpkgs.nixlore.dev>
In-Reply-To: <134177@nixpkgs.nixlore.dev>
References: <134177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134177#issuecomment-900511303
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review` happy, macos 10.15 & nixos x86_64.
> 
> (_except_ for the classic problem of a macos machine being unable to build both `python38Packages.asyncio-nats-client` and `python39Packages.asyncio-nats-client` at the same time due to port collisions in the tests)

That's an issue with python packages and nixpkgs-review. they can't both exist in the review shell :(
