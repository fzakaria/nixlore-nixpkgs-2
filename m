From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dropbear: enable static build on musl
Date: Tue, 08 Sep 2020 04:44:06 +0000
Message-ID: <97376.c688615436@nixpkgs.nixlore.dev>
In-Reply-To: <97376@nixpkgs.nixlore.dev>
References: <97376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97376#issuecomment-688615436
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that I was operating under the false belief that `pkgsMusl` was supposed to produce statically linked builds. It seems that it's supposed to produce dynamically linked musl builds, whereas `pkgsStatic` is supposed to produce statically linked musl builds.

However, the segfaults on AArch64 were real. I'll try and reproduce them once more.
