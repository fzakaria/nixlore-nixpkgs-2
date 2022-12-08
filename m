From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Thu, 08 Dec 2022 05:24:03 +0000
Message-ID: <205069.c1342066909@nixpkgs.nixlore.dev>
In-Reply-To: <205069@nixpkgs.nixlore.dev>
References: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069#issuecomment-1342066909
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be a hard task, even if the issue around git is resolved, as the upstream build system downloads various things from the internet. However if you just wish to make it work, check https://zimbatm.com/notes/nix-packaging-the-heretic-way out for someways to get it done quick and dirty.
