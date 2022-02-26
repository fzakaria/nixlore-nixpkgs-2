From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jool: 4.1.6 -> 4.1.7
Date: Sat, 26 Feb 2022 14:26:37 +0000
Message-ID: <161915.c1052142473@nixpkgs.nixlore.dev>
In-Reply-To: <161915@nixpkgs.nixlore.dev>
References: <161915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161915#issuecomment-1052142473
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unrelated to the version bump but this is also missing `meta.license` in default.nix
It should be `gpl2Only` according to [upstream notice](https://github.com/NICMx/Jool/blob/v4.1.7/LICENSE).
