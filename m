From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: reenable jemalloc
Date: Tue, 14 Dec 2021 17:58:32 +0000
Message-ID: <150739.c993835901@nixpkgs.nixlore.dev>
In-Reply-To: <150739@nixpkgs.nixlore.dev>
References: <150739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150739#issuecomment-993835901
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also opened #148107 to fix it in clang.
As I know, the original crash issue is about `jemalloc` and `clang` disagree. Since we use both of them from `nixpkgs` instead of bundled ones, doesn't this PR bring the crash issue back?
Could you please build `firefox` on this PR and try the crash POC from [this comment](https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974330439)?
