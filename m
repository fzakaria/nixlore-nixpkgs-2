From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-c?= =?utf-8?q?li/pulls/1_has_long_been_m=E2=80=A6?=
Date: Wed, 12 May 2021 15:12:39 +0000
Message-ID: <122730.c839853780@nixpkgs.nixlore.dev>
In-Reply-To: <122730@nixpkgs.nixlore.dev>
References: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730#issuecomment-839853780
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've pinged the [wally-cli](https://github.com/zsa/wally-cli) maintainer [to try to fix this build issue](https://twitter.com/fuzzybear3965/status/1392495817999753223?s=20). It's just a linting error, though, so we can either:
1) Wait on a new release (trying to contact maintainer)
2) Pin the `rev` in `default.nix` to something equal or later to https://github.com/zsa/wally-cli/commit/0cf3dd904c5d67278d04182debb310c370754da6 .
