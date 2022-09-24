From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qcdnum: 17-01-15 -> 18-00-00
Date: Sat, 24 Sep 2022 05:00:34 +0000
Message-ID: <192581.c1256860426@nixpkgs.nixlore.dev>
In-Reply-To: <192581@nixpkgs.nixlore.dev>
References: <192581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192581#issuecomment-1256860426
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for kicking off the build for `xfitter`. `root` is failing on aarch64-darwin and aarch64-linux.

On aarch64-darwin, we are at least running into https://github.com/root-project/root/issues/9524. The vendored LLVM in `root` needs https://github.com/llvm/llvm-project/commit/f724ce0d73eb3f85364e346a036588825bc47567.

On aarch64-linux, the error looks like https://github.com/root-project/root/issues/9285, but that was closed. Maybe it has to do with the version of GCC being used, but I don't have an aarch64-linux machine on which to test.

I'm going to pause my investigation at this point. As a matter of principle, I understand but don't like the copyright transfer required to contribute to the repository.
