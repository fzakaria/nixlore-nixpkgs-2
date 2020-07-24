From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.trezor: enable shell completion
Date: Fri, 24 Jul 2020 13:35:06 +0000
Message-ID: <93767.r454890315@nixpkgs.nixlore.dev>
In-Reply-To: <93767@nixpkgs.nixlore.dev>
References: <93767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93767#pullrequestreview-454890315
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Autocomplete tested in bash - works, although it's a tad slow (as advertised).

Running `trezorctl --version` got me an exception, wondering if anyone else experiences the same issues, but it's not related to this PR, I've verified it's throwing the same exception in current merged version (0.12.0)

Reviewed-by: 1000101 <1000101@users.noreply.github.com>
