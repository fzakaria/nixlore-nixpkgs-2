From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Wed, 31 Mar 2021 11:45:25 +0000
Message-ID: <118115.c811000377@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-811000377
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @FRidh NixOS module system already imports nixpkgs automatically and passes config to it. If the allowUnfreePredicate is set properly where it should be, there shouldn't be any problems. I don't think a documentation update is needed here since this option's semantics or usage pattern isn't changed or affected in any way by flakes.

Right, I was mixing up nixos-rebuild with the nix commands.
