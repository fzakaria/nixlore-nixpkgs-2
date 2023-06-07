From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-02
Date: Wed, 07 Jun 2023 12:55:23 +0000
Message-ID: <235556.c1580760802@nixpkgs.nixlore.dev>
In-Reply-To: <235556@nixpkgs.nixlore.dev>
References: <235556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235556#issuecomment-1580760802
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it is suspicious. Is it possible that whatever mechanism bypasses `impure.nix` also specifies `null` for `crossPlatform`, causing [whatever this is](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/top-level/default.nix#L64) (what is that?) to do a thing?

I haven't bothered to investigate further because it was my understanding that cross-compiling for the same `hostPlatform` and `buildPlatform` should be identical to not cross-compiling at all. I was under the impression that this is important to Nixpkgs. Am I mistaken?
