From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Kernels 2021-09-12
Date: Mon, 13 Sep 2021 08:07:23 +0000
Message-ID: <137520.c917944206@nixpkgs.nixlore.dev>
In-Reply-To: <137520@nixpkgs.nixlore.dev>
References: <137520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137520#issuecomment-917944206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When hardened kernels get broken, what about using `meta.broken` or `assert` to error out during evaluation already?
- users will get early notice before attempting the build that's bound to fail
- the introduced failures won't clutter Hydra comparisons so much (it's hundreds of jobs; removed/new would be separate from newly failing)
