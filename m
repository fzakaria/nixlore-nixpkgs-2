From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: improve cross compilation with clang
Date: Tue, 16 Feb 2021 19:03:29 +0000
Message-ID: <113225.c780052618@nixpkgs.nixlore.dev>
In-Reply-To: <113225@nixpkgs.nixlore.dev>
References: <113225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225#issuecomment-780052618
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Darwin, this is because the Apple does not use LLVM’s bintools, but a mixture of custom or BSD variants. They are available under the regular unprefixed names.

It might be necessary if one was trying to use LLVM’s bintools to perform Nix builds. But I am not sure this is supported and I presume it would be better to normalize the names then.
