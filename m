From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cvxpy: 1.1.11 -> 1.1.12
Date: Mon, 12 Apr 2021 13:59:37 +0000
Message-ID: <119225.c817836308@nixpkgs.nixlore.dev>
In-Reply-To: <119225@nixpkgs.nixlore.dev>
References: <119225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119225#issuecomment-817836308
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

r-rmcgibbo failure on aarch64 is pre-existing.

It looks like they recently added some OpenMP based parallelization. We may want to update the expression to compile that in? https://github.com/cvxgrp/cvxpy/releases/tag/v1.1.11
