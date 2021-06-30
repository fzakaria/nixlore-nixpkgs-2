From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-install: build system using local nix store first
Date: Wed, 30 Jun 2021 07:29:01 +0000
Message-ID: <128698.c871164359@nixpkgs.nixlore.dev>
In-Reply-To: <128698@nixpkgs.nixlore.dev>
References: <128698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128698#issuecomment-871164359
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure it's a good idea to use the local store: when I tried it it filled up the disk pretty much immediately and nearly OOMed.

I agree with you, but for most this is just "I tried to install NixOS, and it failed. It's terrible".

The correct solution is a lot more involved, this is a "should work for most people" solution. Where as the current situation is, "any new path which needs to be created will fail your install"
