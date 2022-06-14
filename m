From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Bazel runtime dependencies in PATH
Date: Tue, 14 Jun 2022 00:35:44 +0000
Message-ID: <177507.r1005100578@nixpkgs.nixlore.dev>
In-Reply-To: <177507@nixpkgs.nixlore.dev>
References: <177507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177507#pullrequestreview-1005100578
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The fix itself looks good, but why does https://github.com/NixOS/nixpkgs/blob/5f2eb57725ce3781e01046ed26ad922d13900402/pkgs/development/tools/build-managers/bazel/python-bin-path-test.nix not reproduce the failure? Can you either add a new test or modify the existing one so it reproduces the failure? Otherwise we'll risk regressing this when we're changing the package in the future.
