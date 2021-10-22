From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable parallel builds by default (at least `enableParallelBuilding = true`)
Date: Fri, 22 Oct 2021 01:59:42 +0000
Message-ID: <142338.c949206808@nixpkgs.nixlore.dev>
In-Reply-To: <142338@nixpkgs.nixlore.dev>
References: <142338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142338#issuecomment-949206808
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would hazard a guess that most of the parallel fails are from raw makefiles. Usually autoconf generates sound dependency graphs but hand-written make rules can be dicey. Does that line up with the results from your PoC sample?
