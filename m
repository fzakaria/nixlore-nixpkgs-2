From: "khuey" <khuey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve support for the rr debugger in nixos containers
Date: Mon, 05 Oct 2020 15:14:13 +0000
Message-ID: <99535.c703698316@nixpkgs.nixlore.dev>
In-Reply-To: <99535@nixpkgs.nixlore.dev>
References: <99535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99535#issuecomment-703698316
X-GitHub-Login: khuey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @khuey should programs run in `rr record` be able to see rr's syscalls? ausyscall doesnt list any syscalls around 1000 in `rr record ausyscall --dump`. To be clear, I don't expect it to, I'm just checking.

In general no, a tracee would never see rr's private syscalls. They are listed in the `rr dump` output (as `rrcall_whatever`)
