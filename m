From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Thu, 08 Dec 2022 06:28:34 +0000
Message-ID: <205069.c1342133828@nixpkgs.nixlore.dev>
In-Reply-To: <205069@nixpkgs.nixlore.dev>
References: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069#issuecomment-1342133828
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git issue seems to be related to our git fetcher, trying to run `git status` in postPatch shown that the repo is in a dirty status, and none of the submodules exists.
