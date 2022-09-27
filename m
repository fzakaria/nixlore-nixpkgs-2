From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Tue, 27 Sep 2022 00:30:12 +0000
Message-ID: <144704.c1258819394@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-1258819394
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building `rustc` with jemalloc was reverted to unblock staging-next. https://github.com/NixOS/nixpkgs/issues/162137

We should be able to revert the revert in the next staging cycle so hopefully `rustc` without jemalloc should only be in the unstable channels for a couple of weeks.
