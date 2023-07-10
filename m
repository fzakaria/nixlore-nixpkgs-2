From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.stdenv: allow `patchShebangs` during the bootstrap
Date: Mon, 10 Jul 2023 00:59:04 +0000
Message-ID: <242519.c1627897234@nixpkgs.nixlore.dev>
In-Reply-To: <242519@nixpkgs.nixlore.dev>
References: <242519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242519#issuecomment-1627897234
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting this to review. I had to build link bash against the system CoreFoundation to break a dependency cycle on x86_64-darwin.

I was able to successfully build a stdenv on both x86_64-darwin and aarch64-darwin, and I was able to build pyicu on aarch64-darwin. I feel pretty confident pyicu will build on x86_64-darwin, but I don’t want to delay longer than necessary.
