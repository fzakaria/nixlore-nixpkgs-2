From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: drop musl flags, per upstream's note (!)
Date: Tue, 01 Feb 2022 16:07:19 +0000
Message-ID: <157625.c1027010894@nixpkgs.nixlore.dev>
In-Reply-To: <157625@nixpkgs.nixlore.dev>
References: <157625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157625#issuecomment-1027010894
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If that's not desired, we can temporarily leave the attribute as an
empty string to keep the non-musl case intact.

Would make sense for a quick release to nixos-unstable, but that doesn't seem useful. Best to just target `staging`.
