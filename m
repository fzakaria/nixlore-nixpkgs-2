From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Sat, 01 Oct 2022 00:26:56 +0000
Message-ID: <144704.c1264152210@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-1264152210
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rustc` with jemalloc has been fixed, ~~included in the current `staging-next`. https://github.com/NixOS/nixpkgs/pull/193494~~ now in master.
