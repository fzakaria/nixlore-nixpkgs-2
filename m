From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-22.05] tzdata: 2022e -> 2022f
Date: Mon, 31 Oct 2022 16:16:14 +0000
Message-ID: <198698.c1297335608@nixpkgs.nixlore.dev>
In-Reply-To: <198698@nixpkgs.nixlore.dev>
References: <198698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198698#issuecomment-1297335608
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into why Darwin on staging is broken by this, and it's because upstream [has issues building](https://mm.icann.org/pipermail/tz/2022-October/032168.html). I'm testing a fix locally, but it will take some time to build.
