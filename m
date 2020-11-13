From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Fri, 13 Nov 2020 01:29:24 +0000
Message-ID: <100007.c726448492@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#issuecomment-726448492
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I built all of these packages locally, so it should be good for review. This can also test for #102724, the only thing missing before merge is removing the ``testing: timeout long tests`` commit (maybe, unless you'd prefer to have it in there for regular builds, but that could be flaky depending on server load) pending your review.
