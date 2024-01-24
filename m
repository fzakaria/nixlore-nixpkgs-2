From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Wezterm (x86-64 darwin)
Date: Wed, 24 Jan 2024 17:03:54 +0000
Message-ID: <239384.c1908558456@nixpkgs.nixlore.dev>
In-Reply-To: <239384@nixpkgs.nixlore.dev>
References: <239384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239384#issuecomment-1908558456
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ll take a look at this more closely when I’m back home this evening. Most likely, it’s an issue with the stdenv used by `buildRustPlatform`. You have to override its stdenv. It’s not enough just overriding the one used by `rustPlatform`.
