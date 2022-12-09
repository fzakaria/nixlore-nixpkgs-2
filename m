From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail to build RISC-V GNU Compiler Toolchain in NixOS;
Date: Fri, 09 Dec 2022 04:23:59 +0000
Message-ID: <205069.c1343831947@nixpkgs.nixlore.dev>
In-Reply-To: <205069@nixpkgs.nixlore.dev>
References: <205069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205069#issuecomment-1343831947
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I double checked the output of `fetchFromGitHub`, it is producing the right files, something must have happened in the unpackPhase or patchPhase.~~ Nope, the output is indeed dirty, let me investigate further.
