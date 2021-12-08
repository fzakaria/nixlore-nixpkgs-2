From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Wed, 08 Dec 2021 20:32:08 +0000
Message-ID: <121323.c989173103@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-989173103
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phirsch I'd experiment with an overlay modifying `stdenv` first. Big problem is that we still need to use gcc for central stuff like `glibc` and `libgcc`. After that we could think about a way to get such a package set more conveniently, but I'm not sure what it should look like, tbh.
