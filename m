From: "rgommers" <rgommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 9.0.1 -> 11.1.0
Date: Mon, 31 Jul 2023 16:23:09 +0000
Message-ID: <246200.c1658719714@nixpkgs.nixlore.dev>
In-Reply-To: <246200@nixpkgs.nixlore.dev>
References: <246200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246200#issuecomment-1658719714
X-GitHub-Login: rgommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm that's puzzling. If the build uses `pythran` 0.13.1 and `xsimd` 11, that's the same as we use upstream and in other places (conda-forge, other Linux distros). Although note that `xsimd` is vendored inside `pythran` and I don't think it's explicitly unvendored here, so I was already puzzled at how xsimd 9.0.1 could be picked up.
