From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aishell: add new package
Date: Wed, 22 Feb 2023 03:07:32 +0000
Message-ID: <217609.r1308452781@nixpkgs.nixlore.dev>
In-Reply-To: <217609@nixpkgs.nixlore.dev>
References: <217609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217609#pullrequestreview-1308452781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is not a Python module and should thus be moved to somewhere under `pkgs/tools` and called from `pkgs/top-level/all-packages.nix`.

Please specify `format`, use `fetchFromGitHub`, and don't forget to add `propagatedBuildInputs`.
