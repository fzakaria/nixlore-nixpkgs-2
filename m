From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] openssl: 1.1.1j -> 1.1.1k
Date: Thu, 25 Mar 2021 13:53:43 +0000
Message-ID: <117589.c806790610@nixpkgs.nixlore.dev>
In-Reply-To: <117589@nixpkgs.nixlore.dev>
References: <117589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117589#issuecomment-806790610
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Verified the build locally. I'm inclined to wait on ofborg to agree prior to merge.

BTW Yes this is a mass rebuild, however this is part of why we have staging: so critical fixes like this PR can go right to master and have a rapid turnaround in Hydra due to a clean master branch.
