From: "phirsch" <phirsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Thu, 09 Dec 2021 10:59:06 +0000
Message-ID: <121323.c989743151@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-989743151
X-GitHub-Login: phirsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Yes, this is exactly what I tried, but I haven't found a way to selectively disable those flags for the gcc steps you mentioned. @adisbladis provided some code for working with other compilers, but I haven't had time to properly work through and understand that yet. (I would love to continue this discussion and learn how to do this, but I wonder whether we are digressing too far off-topic here - although you could argue that supporting clang-specific flags for the whole set of pkgsLLVM might well be an objective and thus on-topic, especially if this provides a very user-friendly way to employ advanced C++ memory diagnostics for troubleshooting purposes - which might benefit the wider community, even beyond nix/nixpkgs.)
