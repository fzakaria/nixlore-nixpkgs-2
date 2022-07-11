From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Mon, 11 Jul 2022 13:02:12 +0000
Message-ID: <180015.c1180382565@nixpkgs.nixlore.dev>
In-Reply-To: <180015@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#issuecomment-1180382565
X-GitHub-Login: alexreinking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe in MacOS it should be the case to force GCC compiler instead of default Clang?

Halide is absolutely expected to buildable with Clang (and GCC). We should get to the bottom of this. I haven't seen this particular linker error while building Halide before.
