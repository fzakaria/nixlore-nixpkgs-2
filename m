From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary Build of Julia 1.7: julia_17-bin
Date: Thu, 02 Dec 2021 23:00:33 +0000
Message-ID: <148339.c985070420@nixpkgs.nixlore.dev>
In-Reply-To: <148339@nixpkgs.nixlore.dev>
References: <148339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148339#issuecomment-985070420
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, getting 1.7 packaged would be dope. And AFAIU there's no good reason for the lts versions to be outdated. We just need to get around to fixing them. The big problem with Julia is that source builds don't really work for any of the recent releases. I've wasted many hours trying to fix them. I think the easiest way forward is to just do the binary `-bin` releases. Previously there was some contention about whether or not we should ever alias `julia-lts` to a `-bin` package. But there's no reason for the `-bin` packages to be outdated AFAIK.

The search.nixos.org issue has been brought up in the past (https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-982094681) but I don't think there's a bug report for it yet. No idea why that's failing...
