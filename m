From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packetdrill: pull upstream fix for fno-common tollchains
Date: Thu, 14 Oct 2021 04:53:51 +0000
Message-ID: <141574.c942945753@nixpkgs.nixlore.dev>
In-Reply-To: <141574@nixpkgs.nixlore.dev>
References: <141574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141574#issuecomment-942945753
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Upstream patch lgtm
* Verified locally that package fails on fno-common compilers without the patch, and succeeds with it

Result of `nixpkgs-review pr 141574` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- packetdrill
