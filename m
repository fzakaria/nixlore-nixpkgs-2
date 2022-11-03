From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] doc/stdenv/cross-compilation.chapter.md: explain tuples
Date: Thu, 03 Nov 2022 23:43:52 +0000
Message-ID: <180030.r1167782939@nixpkgs.nixlore.dev>
In-Reply-To: <180030@nixpkgs.nixlore.dev>
References: <180030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180030#pullrequestreview-1167782939
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I strongly recommend using the correct data types for the things you want to describe. Use callouts, use lists if you have multiple (similar) items. This is much easier to read.

Avoid long blocks of text. The manuals are already very dense, which makes them to read. Reference manuals are for looking things up, and information should be arranged accordingly to make that as easy as possible.

Always link to definitions of terms, otherwise readers will have to either guess or do their own research to find out what you mean.

Here are some [general guidelines for writing documentation](https://github.com/NixOS/nix.dev/blob/2d989f4bda28317484ee5c7a3852e3698fc1f53a/CONTRIBUTING.md#guidelines) in the Nix ecosystem.
