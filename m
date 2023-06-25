From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pianoteq/version update add standard versions
Date: Sun, 25 Jun 2023 09:23:23 +0000
Message-ID: <239431.c1605985721@nixpkgs.nixlore.dev>
In-Reply-To: <239431@nixpkgs.nixlore.dev>
References: <239431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239431#issuecomment-1605985721
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is much better!
There's still a few small things to fix:
- Commits should be prefixed with `pianoteq:` to indicate what package they are about. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
- Avoid formatting changes just because or put them in a separate commit.
- There's logically two changes here so there should be two commits with the following messages and content:
  1. `pianoteq.{stage-trial,standard-trial}: 8.0.8 -> 8.1.1`
  2. `pianoteq: add standard-6, standard-7 and standard-8`
