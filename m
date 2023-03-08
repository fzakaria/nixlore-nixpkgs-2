From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keystone: make sure dylib's install name is correct on darwin
Date: Wed, 08 Mar 2023 21:11:25 +0000
Message-ID: <217201.c1460880986@nixpkgs.nixlore.dev>
In-Reply-To: <217201@nixpkgs.nixlore.dev>
References: <217201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217201#issuecomment-1460880986
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@raehik Yeah, asking myself the same question as you, but not sure. The rpath business comes up on darwin from time to time, but I don't feel like it should be a problem in this instance — it also doesn't seem to be for other libraries in `haskellPackages`.

`keystone` does not have a lot of reverse dependencies in nixpkgs, so maybe there is an issue there, who knows.
