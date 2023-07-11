From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbpf: 1.2.0 -> 1.2.2
Date: Tue, 11 Jul 2023 08:21:10 +0000
Message-ID: <242723.c1630371759@nixpkgs.nixlore.dev>
In-Reply-To: <242723@nixpkgs.nixlore.dev>
References: <242723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242723#issuecomment-1630371759
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's the problem with `staging`-targeted PRs.  The CI merges both branches together, but that's typically very expensive to test and you may be running into other bugs anyway (with higher probability than on `master`).
