From: "rowanG077" <rowanG077@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: intel-graphics-compiler is not being fetched from the cache and the compilation fails
Date: Wed, 04 May 2022 20:53:41 +0000
Message-ID: <169729.c1117929333@nixpkgs.nixlore.dev>
In-Reply-To: <169729@nixpkgs.nixlore.dev>
References: <169729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169729#issuecomment-1117929333
X-GitHub-Login: rowanG077
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was allready working on a PR for this and I only just now found this thread. The approach I took is similar to @calbrecht but I didn't update `spirv-tools`, `spirv-headers` and `glslang` since the versions in nixpkgs are already newer. Once I verified it works for me I can send in a PR. I was also the one who did the last update.
