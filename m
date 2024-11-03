From: "daniels" <daniels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby: jit support
Date: Sun, 03 Nov 2024 21:24:48 +0000
Message-ID: <125260.c2453581916@nixpkgs.nixlore.dev>
In-Reply-To: <125260@nixpkgs.nixlore.dev>
References: <125260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125260#issuecomment-2453581916
X-GitHub-Login: daniels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, @doronbehar, I've disabled with `yjitSupport = false`, and it works well enough. But yes, I wish this was available in the binary cache. It's not like I believe the binary cache should provide every conceivable configuration, but as the difference is this huge I think it might be called for in this case.

(For me the required rebuild hits three times - I build for aarch64-darwin, aarch64-linux, and x86_64-linux on my machine.)
