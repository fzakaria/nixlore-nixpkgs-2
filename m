From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdlog: fix cross-compilation
Date: Fri, 15 Sep 2023 07:16:01 +0000
Message-ID: <255212.c1720793498@nixpkgs.nixlore.dev>
In-Reply-To: <255212@nixpkgs.nixlore.dev>
References: <255212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255212#issuecomment-1720793498
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This can be fixed either by moving catch2 to buildInputs or by only building the tests when doCheck is true.

TBH I find the former approach to be better. Compilation of the testsuite is also a good test in itself, especially for cross. It also avoids all the complexity introduced with the currently proposed patch.
