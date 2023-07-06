From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Split nixos/nix-daemon.nix
Date: Thu, 06 Jul 2023 17:43:02 +0000
Message-ID: <241690.c1624081451@nixpkgs.nixlore.dev>
In-Reply-To: <241690@nixpkgs.nixlore.dev>
References: <241690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241690#issuecomment-1624081451
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've considered that, but then I didn't because that would be a significant change to the directory layout.
I'd like for something like RFC 140 to apply here - the one that puts all packages in an effectively flat directory, but that should be a community decision, not just me going wild :cowboy_hat_face: 
The locations I did end up picking are the ones that seem most applicable, and to be honest I think they do provide some useful structure. Not structure that couldn't be achieved otherwise, but welcome structure nonetheless.
