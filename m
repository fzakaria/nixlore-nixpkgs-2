From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cp2k: enable SIRIUS planewave code and optimisations
Date: Thu, 05 Oct 2023 15:21:16 +0000
Message-ID: <258863.c1749122184@nixpkgs.nixlore.dev>
In-Reply-To: <258863@nixpkgs.nixlore.dev>
References: <258863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258863#issuecomment-1749122184
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is as simple `buildInputs = ... lib.optional stdenv.isDarwin llvmPackages.openmp`?
However, were these packages ever intended to run on Darwin?
