From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Wed, 17 Jan 2024 13:48:41 +0000
Message-ID: <256956.c1895850365@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1895850365
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed swift-format by downgrading the swift-argument-parser dependency to 1.2.3 for now.

I'm not sure why Darwin fails like that. `CLOCK_MONOTONIC` should be available in `>=10.12`. Hoping I'll be able to debug sometime soon.
