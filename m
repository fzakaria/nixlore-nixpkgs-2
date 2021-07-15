From: "mikepurvis" <mikepurvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 propagate dependencies
Date: Thu, 15 Jul 2021 14:17:49 +0000
Message-ID: <130268.c880732963@nixpkgs.nixlore.dev>
In-Reply-To: <130268@nixpkgs.nixlore.dev>
References: <130268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130268#issuecomment-880732963
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, looking through [`CeresConfig.cmake`](https://github.com/ceres-solver/ceres-solver/blob/2.0.0/cmake/CeresConfig.cmake.in), it appears that Eigen should also be propagated.

Ah, good point. Will fix— I think I maybe just didn't hit that because so many things pull in eigen that I had it from elsewhere.
