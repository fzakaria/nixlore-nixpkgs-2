From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Mon, 05 Oct 2020 13:13:29 +0000
Message-ID: <99535.c703623177@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703623177
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One can use the `ausyscall` program from the `audit` package to enumerate syscalls.

@khuey should programs run in `rr record` be able to see rr's syscalls? ausyscall doesnt list any syscalls around 1000 in `rr record ausyscall --dump`. To be clear, I don't expect it to, I'm just checking.

Edit: ok, jury is still out on syscall dump tools. Most tools just seem to dump from a precompiled table.
This seems promising https://github.com/micksmix/syscallenum .
