From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] suitesparse: 5.7.2 -> 5.8.1
Date: Thu, 01 Oct 2020 18:57:00 +0000
Message-ID: <98485.c702333783@nixpkgs.nixlore.dev>
In-Reply-To: <98485@nixpkgs.nixlore.dev>
References: <98485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98485#issuecomment-702333783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But it would be nice to put the BLAS-related changes in a separate commit to make it easier to inspect the history in the future.

Done.

> it has a lot of reverse-dependencies

I tested octave to build and run with this update, along with other related PRs merged (#98499 https://github.com/NixOS/nixpkgs/pull/98500 & https://github.com/NixOS/nixpkgs/pull/98501). I didn't test suitesparse related functionality though.
