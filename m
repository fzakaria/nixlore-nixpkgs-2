From: "jonasnick" <jonasnick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add btcpayserver
Date: Sun, 06 Sep 2020 20:58:55 +0000
Message-ID: <95104.c687899979@nixpkgs.nixlore.dev>
In-Reply-To: <95104@nixpkgs.nixlore.dev>
References: <95104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95104#issuecomment-687899979
X-GitHub-Login: jonasnick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice improvements @erikarvstedt. Agree that they should be added to this PR. I also like that you kept the common-updater very general and simplified the build phase.

My generated deps.nix differs in the order of the listed dependencies because [this sort](https://github.com/erikarvstedt/nixpkgs/commit/5726e4628768e2323e1be96030b1ea8d10e5251a#diff-c8d257a4a48c5e0877b12b5dbbdc58c6R38) on my machine puts `.` before `/`. Perhaps need to set `LC_ALL`? I tried a few values but couldn't reproduce your order.
