From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enable tests for Halide; replace llvmPackages.stdenv with stdenv
Date: Mon, 22 May 2023 21:35:45 +0000
Message-ID: <224473.c1558047656@nixpkgs.nixlore.dev>
In-Reply-To: <224473@nixpkgs.nixlore.dev>
References: <224473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224473#issuecomment-1558047656
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, it might be better to disable all performance tests, since one other already failed here in CI. I think there are enough correctness tests in halide to ensure that the installation is successful.
