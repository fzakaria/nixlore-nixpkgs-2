From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guestfs-tools: fix virt-builder
Date: Fri, 09 Dec 2022 06:47:17 +0000
Message-ID: <203891.r1211199514@nixpkgs.nixlore.dev>
In-Reply-To: <203891@nixpkgs.nixlore.dev>
References: <203891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203891#pullrequestreview-1211199514
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Things done:
- [x] built on `x86-linux`
- [x] ran `result/bin/virt-builder --list` successfully (without this PR it does nothing)
- [x] yak-shaved the ocaml runtime
- [ ] found a good reason why `caml_executable_name()` chases symlinks out of `/proc/self/exe` instead of using `argv[0]`

Reviewed-by: ghost <ghost@users.noreply.github.com>
