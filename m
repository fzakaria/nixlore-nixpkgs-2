From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.cython: restrict patch to python versions where the API exists
Date: Fri, 28 Oct 2022 22:50:19 +0000
Message-ID: <198302.c1295595671@nixpkgs.nixlore.dev>
In-Reply-To: <198302@nixpkgs.nixlore.dev>
References: <198302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198302#issuecomment-1295595671
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thanks for the heads up! I tested cypari2 out of an abundance of caution, but it turns out to be incompatible with Python 3.11 for reasons unrelated to this PR (https://github.com/sagemath/cypari2/issues/114). It was fixed upstream (https://github.com/sagemath/cypari2/pull/120), but I think we can afford to wait for a new cypari2 release since Python 3.11 is opt-in in Nixpkgs for now. Either way, the compilation problem is caused solely by Python 3.11 and not by this PR.
