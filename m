From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia_18-bin: add darwin support
Date: Wed, 14 Dec 2022 14:06:03 +0000
Message-ID: <205584.c1351419007@nixpkgs.nixlore.dev>
In-Reply-To: <205584@nixpkgs.nixlore.dev>
References: <205584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205584#issuecomment-1351419007
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`getipaddr()` returns the local IP address by filtering the result of libuv's `uv_interface_addresses`, and it does work on my machine even in a sandbox. I don't see an easy way to intercept this.

And I've now added myself as a maintainer.
