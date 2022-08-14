From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidjson: fix cross compilation, cleanup checkPhase
Date: Sun, 14 Aug 2022 04:48:24 +0000
Message-ID: <186559.c1214284724@nixpkgs.nixlore.dev>
In-Reply-To: <186559@nixpkgs.nixlore.dev>
References: <186559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186559#issuecomment-1214284724
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gtest isn't needed at runtime, so this doesn't make sense to me. Can't we just set `doCheck = false` when cross compiling?
I remember not including valgrind for some reason. Maybe some tests are flaky?
