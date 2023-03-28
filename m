From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 15:19:44 +0000
Message-ID: <223518.c1487094158@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1487094158
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since my server runs with `kernel.yama.ptrace_scope = 3`, I tried with nix-shell on my desktop and I can reproduce the issue here too. I attach the result of `env RELEASE_COOKIE=/var/lib/pleroma/.cookie strace -o pleroma.strace pleroma start` [pleroma.txt](https://github.com/NixOS/nixpkgs/files/11091078/pleroma.txt). I can't see anything wrong... thank you anyway.
