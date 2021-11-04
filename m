From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perceptualdiff is not supported on Apple M1
Date: Thu, 04 Nov 2021 06:30:09 +0000
Message-ID: <144311.c960492136@nixpkgs.nixlore.dev>
In-Reply-To: <144311@nixpkgs.nixlore.dev>
References: <144311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144311#issuecomment-960492136
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please run `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A perceptualdiff` and report whether
- [ ] it builds without error
- [ ] produces a working binary

Then we can simply add M1 to the list of supported platforms.
