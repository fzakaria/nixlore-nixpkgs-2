From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: add descriptive messages when marked broken
Date: Mon, 18 Sep 2023 17:28:28 +0000
Message-ID: <255904.c1724052081@nixpkgs.nixlore.dev>
In-Reply-To: <255904@nixpkgs.nixlore.dev>
References: <255904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255904#issuecomment-1724052081
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked in the dev chat again and it does seem [preferable](https://matrix.to/#/!kjdutkOsheZdjqYmqp:nixos.org/$PmG7eyqSq8wuo4FDoNYW3wq-9_ScXZBbpm-CxIWaYE8?via=nixos.org&via=matrix.org&via=nixos.dev) that we keep `meta.broken` side effect-free.

What do you think about moving `conditions` to the `passthru`, so that when we encounter the failure we could still figure out the exact cause using `nix eval`?
