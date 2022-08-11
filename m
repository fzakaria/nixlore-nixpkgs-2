From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Thu, 11 Aug 2022 07:29:47 +0000
Message-ID: <185742.c1211641646@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1211641646
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah there might be a limit to how far we can pursue this path. For libc and toolchains that share one frontend, like gcc and clang, if the compiler is configured correctly, with the right builtins, `--print-file-name` / `-print-prog-name` should work to an extent.

@AndersonTorres yes, that is a good idea, I will make a post for Bazel as I'm most familiar with that.
