From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump R packages
Date: Thu, 06 May 2021 23:01:56 +0000
Message-ID: <121819.c833931216@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819#issuecomment-833931216
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a test expression in `test-expression.nix` and a [section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/r.section.md#testing-if-the-nix-expression-could-be-evaluated) in the docs describing it. It actually fails on this pull request, so there's some fixing to be done. Normally I think we just make sure everything evaluates fine and don't explicitly check everything builds (hence the `--dry-run`).

Otherwise though, hydra could build  them, not  sure why it doesn't.
