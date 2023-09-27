From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.openai: 0.28.0 -> 0.28.1
Date: Wed, 27 Sep 2023 00:55:48 +0000
Message-ID: <257490.c1736498413@nixpkgs.nixlore.dev>
In-Reply-To: <257490@nixpkgs.nixlore.dev>
References: <257490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257490#issuecomment-1736498413
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All build failures from `nixpkgs-review` are unrelated to this update:
* On `*-darwin`, `checkov` fails due to existing build issue with `igraph`.
* On `aarch64-darwin`, `openai-full` fails due to existing build issue with `python310Packages.pandas-stubs`.
* On `aarch64-linux`, all build failures are due to existing build issue with `python310Packages.resampy`.
