From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.8 -> 1.1.10
Date: Wed, 17 Feb 2021 20:29:53 +0000
Message-ID: <113412.c780833444@nixpkgs.nixlore.dev>
In-Reply-To: <113412@nixpkgs.nixlore.dev>
References: <113412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113412#issuecomment-780833444
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this died on ofborg eval because of an issue with master that has been reverted. If you force-push something to the branch, I think it  should trigger ofborg again (and then my my bot which waits on ofborg) to get test on aarch64 which I'm interested in.
