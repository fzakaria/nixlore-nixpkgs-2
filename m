From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Opencv4 tests and blas provider
Date: Sun, 01 Jan 2023 08:33:29 +0000
Message-ID: <208351.c1368386700@nixpkgs.nixlore.dev>
In-Reply-To: <208351@nixpkgs.nixlore.dev>
References: <208351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208351#issuecomment-1368386700
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, x86_64-darwin first had a timeout while building openblas, 2nd try it had a timeout during run of opencv tests. I suspect something is not right with build agent itself and I would disable tests for this platform, because I don't have a machine to test them myself.
