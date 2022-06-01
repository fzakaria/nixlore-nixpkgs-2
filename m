From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: fix enableOptimizations with clang
Date: Wed, 01 Jun 2022 00:29:56 +0000
Message-ID: <164174.c1142862393@nixpkgs.nixlore.dev>
In-Reply-To: <164174@nixpkgs.nixlore.dev>
References: <164174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164174#issuecomment-1142862393
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package in this case is the cpython interpreter. You have to override it with `enableOptimizations = true` and build with clang.
