From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.20.5 -> 1.20.6
Date: Mon, 18 Apr 2022 12:17:04 +0000
Message-ID: <168740.c1101354254@nixpkgs.nixlore.dev>
In-Reply-To: <168740@nixpkgs.nixlore.dev>
References: <168740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168740#issuecomment-1101354254
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the change from [f04a2a4](https://github.com/NixOS/nixpkgs/pull/168740/commits/f04a2a490b4baa236deb50cbaec533ac3e72dada) was sufficient to fix building on `aarch64-darwin`. We still have build failures on it.

Now, `aarch64-darwin` is not really a well supported platform anyway (Tier 3), so we can probably still merge this. I will leave to @06kellyjac to decide though.
