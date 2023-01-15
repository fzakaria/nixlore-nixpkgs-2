From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM.x264: fix build
Date: Sun, 15 Jan 2023 23:25:54 +0000
Message-ID: <210983.r1249383459@nixpkgs.nixlore.dev>
In-Reply-To: <210983@nixpkgs.nixlore.dev>
References: <210983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210983#pullrequestreview-1249383459
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is o.k., but a better way to fix this, I feel like would be to make bintools wrapper link `${prefix}llvm-strings` -> `${prefix}strings`, given that it does link it in the GNU binutils case…
