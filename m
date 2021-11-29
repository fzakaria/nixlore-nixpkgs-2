From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunwind: 1.4.0 -> 1.6.2
Date: Mon, 29 Nov 2021 21:56:07 +0000
Message-ID: <147665.c982059496@nixpkgs.nixlore.dev>
In-Reply-To: <147665@nixpkgs.nixlore.dev>
References: <147665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147665#issuecomment-982059496
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the time being, let's perhaps add `libunwind_1_4` and make it the default version except on riscv64-linux, to maintain the status quo. Then, we can open another PR to transition the default version to 1.6.0, adding per-package overrides where needed.
