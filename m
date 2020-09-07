From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: re-enable AVX512 support
Date: Mon, 07 Sep 2020 04:57:24 +0000
Message-ID: <97306.c688035067@nixpkgs.nixlore.dev>
In-Reply-To: <97306@nixpkgs.nixlore.dev>
References: <97306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97306#issuecomment-688035067
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main reason I disabled it was the negative performance impact. Did you do you a benchmark on a AVX512 enabled CPU?

For one of my models (a transformer network), enabling AVX512 kernels gives a 22% improvement on a Xeon Gold 6138.
