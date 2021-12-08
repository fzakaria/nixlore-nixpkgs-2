From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Wed, 08 Dec 2021 17:52:07 +0000
Message-ID: <121323.c989038661@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-989038661
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phirsch This is due to an use of `targetPackages` and should be "fixed" in <https://github.com/NixOS/nixpkgs/pull/149523>, but not sure if it'll compile as of now.
