From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Too many old Julia versions, 1.5 is not packaged, and all versions fail in tests
Date: Fri, 17 Jul 2020 07:23:35 +0000
Message-ID: <91930.c659918754@nixpkgs.nixlore.dev>
In-Reply-To: <91930@nixpkgs.nixlore.dev>
References: <91930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91930#issuecomment-659918754
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is another approach to avoid running tests: using precompiled binary. I tried downloading the 1.4.2 binary from https://julialang.org/downloads/ and then afterward ran `patchelf` on the binary, then I got a running Julia interpreter just like that.
