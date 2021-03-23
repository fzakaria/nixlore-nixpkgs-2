From: "bgrieder" <bgrieder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: undefined symbol: __clock_nanosleep, version GLIBC_PRIVATE in glibc-2.30
Date: Tue, 23 Mar 2021 18:23:32 +0000
Message-ID: <117388.c805128615@nixpkgs.nixlore.dev>
In-Reply-To: <117388@nixpkgs.nixlore.dev>
References: <117388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117388#issuecomment-805128615
X-GitHub-Login: bgrieder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed it. 
This was due to leftovers in build caches that `cargo clean` would not remove (and without telling about it). 
Leaving this there in case someone hits the same issue
