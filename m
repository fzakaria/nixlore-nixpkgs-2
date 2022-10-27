From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pahole: 1.23 -> 1.24
Date: Thu, 27 Oct 2022 08:06:03 +0000
Message-ID: <194551.c1293147370@nixpkgs.nixlore.dev>
In-Reply-To: <194551@nixpkgs.nixlore.dev>
References: <194551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194551#issuecomment-1293147370
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

grmbl, obviously it'd break only on some kernels... I made the bpf tests run to rebuild the default kernels but that wasn't enough :/

I'll have a quick look now, but it might take me a while (~30mins) to reproduce -- it's probably worth reverting temporarily?
