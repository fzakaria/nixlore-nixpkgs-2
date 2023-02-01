From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: revert to 1.15.1
Date: Wed, 01 Feb 2023 10:45:20 +0000
Message-ID: <212961.c1411849488@nixpkgs.nixlore.dev>
In-Reply-To: <212961@nixpkgs.nixlore.dev>
References: <212961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212961#issuecomment-1411849488
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank I am strongly in favor of reverting the update if we can not get a proper patch. IMHO do not see the point in updating packages at all cost here. It causes a breakage of mpi4py, which is a blocker at the moment for everyone relying on that package.
